using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Text.RegularExpressions;
using System.Collections.Generic;
using Small_Hospital_Patient_Record_System.Business_Layer;
using System.Linq;
using System.Web;
namespace Small_Hospital_Patient_Record_System.Data_Layer
{
    public class DatabaseDB
    {
        private const string MASTER_CONN = @"Data Source=MAYURI_WAGH\SQLEXPRESS;Initial Catalog=master;Integrated Security = True;";

        public static string GetSafeDbName(string hospitalCode)
        {
            if (string.IsNullOrWhiteSpace(hospitalCode))
                throw new ArgumentException("Hospital code is required.");

            // Allow letters, numbers, underscore, hyphen
            string safe = Regex.Replace(hospitalCode, @"[^A-Za-z0-9_\-]", "");
            if (string.IsNullOrEmpty(safe))
                throw new ArgumentException("Hospital code contains no valid characters.");

            return safe + "_Database";
        }
        public string GetHospitalConnection(string hospitalCode)
        {
            // 1) make sure DB exists
            CreateDatabase(hospitalCode);

            // 2) build and return conn string to that DB
            string dbName = GetSafeDbName(hospitalCode);
            return BuildConnToDb(dbName);
        }


        public static string BuildConnToDb(string dbName)
        {
            return $"Data Source=MAYURI_WAGH\\SQLEXPRESS;Initial Catalog={dbName};Integrated Security = True;MultipleActiveResultSets=True";
        }

        public void CreateDatabase(string hospitalCode)
        {
            string dbName = GetSafeDbName(hospitalCode);
            string sql = @"
            IF DB_ID(@DbName) IS NULL
            BEGIN
                DECLARE @sql NVARCHAR(400);
                SET @sql = N'CREATE DATABASE [' + REPLACE(@DbName, ']', ']]') + N']';
                EXEC (@sql);
            END";

            using (var con = new SqlConnection(MASTER_CONN))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@DbName", dbName);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            EnsureUsersTable(dbName);
            SeedDefaultAdmin(dbName);
            EnsurePatientsTable(dbName);
            EnsureClinicSettingsTable(dbName);
            EnsurePrescriptionTables(dbName);
            EnsureImagesTable(dbName);
            EnsureMedicalFitnessTable(dbName);
            EnsureMedicalFitnessProcs(dbName);
            EnsureIllnessCertificateTable(dbName);
            EnsureReferenceTextTable(dbName);
        }

        private void EnsureUsersTable(string dbName)
        {
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(@"
            IF NOT EXISTS (SELECT * FROM sys.objects WHERE name = 'Users' AND type = 'U')
            BEGIN
                CREATE TABLE dbo.Users
                (
                    Id   INT IDENTITY(1,1) PRIMARY KEY,
                    Code NVARCHAR(50) NOT NULL UNIQUE,
                    Pin  NVARCHAR(50) NOT NULL
                );
            END", con))
            {
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public bool ValidateLogin(Database user, string hospitalCode)
        {
            string dbName = GetSafeDbName(hospitalCode);
            bool isValid = false;

            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            {
                try
                {
                    con.Open();

                    string sql = @"
                    SELECT COUNT(*) FROM Users
                    WHERE Code = @UserCode AND Pin = @Pin";

                    using (var cmd = new SqlCommand(sql, con))
                    {
                        cmd.Parameters.AddWithValue("@UserCode", user.Code);
                        cmd.Parameters.AddWithValue("@Pin", user.Pin);

                        int count = (int)cmd.ExecuteScalar();
                        isValid = (count > 0);
                    }
                }
                catch (Exception ex)
                {
                    throw new Exception("Error validating login: " + ex.Message);
                }
            }

            return isValid;
        }

        private void SeedDefaultAdmin(string dbName)
        {
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(@"
            IF NOT EXISTS (SELECT 1 FROM dbo.Users WHERE Code = @code)
            BEGIN
                INSERT INTO dbo.Users (Code, Pin) VALUES (@code, @pin);
            END", con))
            {
                cmd.Parameters.AddWithValue("@code", "123");
                cmd.Parameters.AddWithValue("@pin", "123");
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void EnsurePatientsTable(string dbName)
        {
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(@"
            IF NOT EXISTS (SELECT * FROM sys.objects WHERE name = 'Patients' AND type = 'U')
            BEGIN
                CREATE TABLE dbo.Patients
                (
                    PatientId     INT IDENTITY(1,1) PRIMARY KEY,
                    Name          NVARCHAR(100) NOT NULL,
                    Phone         NVARCHAR(15)  NOT NULL,
                    Age           INT           NOT NULL,
                    Gender        NVARCHAR(20)  NOT NULL,
                    PastHistory   NVARCHAR(MAX) NULL,
                    Allergies     NVARCHAR(MAX) NULL,
                    CreatedAt     DATETIME2(0)  NOT NULL DEFAULT SYSUTCDATETIME()
                );
            END
            ELSE 
            BEGIN
                IF NOT EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'PastHistory' AND Object_ID = Object_ID(N'dbo.Patients'))
                    ALTER TABLE dbo.Patients ADD PastHistory NVARCHAR(MAX) NULL;
                IF NOT EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'Allergies' AND Object_ID = Object_ID(N'dbo.Patients'))
                    ALTER TABLE dbo.Patients ADD Allergies NVARCHAR(MAX) NULL;
                IF NOT EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'FollowUpDays' AND Object_ID = Object_ID(N'dbo.Patients'))
                    ALTER TABLE dbo.Patients ADD FollowUpDays INT NULL;
            END", con))
            {
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void EnsureClinicSettingsTable(string dbName)
        {
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(@"
            IF NOT EXISTS (SELECT * FROM sys.objects WHERE name = 'ClinicSettings' AND type = 'U')
            BEGIN
                CREATE TABLE dbo.ClinicSettings
                (
                    Id INT IDENTITY(1,1) PRIMARY KEY,
                    ClinicName  NVARCHAR(150) NULL,
                    AddressLine NVARCHAR(300) NULL,
                    Phone       NVARCHAR(30)  NULL,
                    DoctorName  NVARCHAR(120) NULL,
                    DegreeLine  NVARCHAR(120) NULL,
                    RegNo       NVARCHAR(50)  NULL,
                    ExtraLine   NVARCHAR(120) NULL
                );
                INSERT INTO dbo.ClinicSettings(ClinicName, AddressLine, Phone, DoctorName, DegreeLine, RegNo, ExtraLine)
                VALUES (N'विजया क्लिनीक', N'4, साईकुर्ती, गणेश डी रोड, जुना आडगाव नाका, पंचवटी, नाशिक - 3', N'9422254995',
                        N'डॉ. रूपेश एस. पटणी', N'B.H.M.S.', N'Reg.No. 22532', N'CCMP (MUHS)');
            END", con))
            {
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void EnsurePrescriptionTables(string dbName)
        {
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(@"
-- ===== Prescriptions =====
IF NOT EXISTS (SELECT * FROM sys.objects WHERE name = 'Prescriptions' AND type = 'U')
BEGIN
    CREATE TABLE dbo.Prescriptions
    (
        PrescriptionId INT IDENTITY(1,1) PRIMARY KEY,
        PatientId      INT NOT NULL FOREIGN KEY REFERENCES dbo.Patients(PatientId) ON DELETE CASCADE,
        VisitDate      DATE NOT NULL,
        Diagnosis      NVARCHAR(MAX) NULL,
        BP_Sys         INT NULL,
        BP_Dia         INT NULL,
        Pulse          INT NULL,
        Weight         DECIMAL(5,1) NULL,
        FollowUpDays   INT NULL,
        Notes          NVARCHAR(MAX) NULL,
        OPDMedicine    NVARCHAR(MAX) NULL,          -- ✅ keep OPDMedicine
        CreatedAt      DATETIME2(0) NOT NULL DEFAULT SYSUTCDATETIME()
    );
END
ELSE
BEGIN
    IF NOT EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'Diagnosis'     AND Object_ID = Object_ID(N'dbo.Prescriptions'))
        ALTER TABLE dbo.Prescriptions ADD Diagnosis NVARCHAR(MAX) NULL;
    IF NOT EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'FollowUpDays'  AND Object_ID = Object_ID(N'dbo.Prescriptions'))
        ALTER TABLE dbo.Prescriptions ADD FollowUpDays INT NULL;
    IF NOT EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'OPDMedicine'   AND Object_ID = Object_ID(N'dbo.Prescriptions'))
        ALTER TABLE dbo.Prescriptions ADD OPDMedicine NVARCHAR(MAX) NULL; -- ✅ ensure on existing DBs
END

-- ===== PrescriptionItems =====
IF NOT EXISTS (SELECT * FROM sys.objects WHERE name = 'PrescriptionItems' AND type = 'U')
BEGIN
    CREATE TABLE dbo.PrescriptionItems
    (
        ItemId           INT IDENTITY(1,1) PRIMARY KEY,
        PrescriptionId   INT NOT NULL FOREIGN KEY REFERENCES dbo.Prescriptions(PrescriptionId) ON DELETE CASCADE,
        DrugName         NVARCHAR(200)  NULL,
        MorningBefore    BIT NULL,      -- ✅ nullable
        MorningAfter     BIT NULL,      -- ✅ nullable
        AfternoonBefore  BIT NULL,      -- ✅ nullable
        AfternoonAfter   BIT NULL,      -- ✅ nullable
        NightBefore      BIT NULL,      -- ✅ nullable
        NightAfter       BIT NULL,      -- ✅ nullable
        Days             INT NULL,
        Remarks          NVARCHAR(500) NULL
    );
END
ELSE
BEGIN
    -- ✅ Flip NOT NULL -> NULL on existing columns (runs safely if already NULL)
    IF EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'MorningBefore'    AND Object_ID = Object_ID(N'dbo.PrescriptionItems'))
        ALTER TABLE dbo.PrescriptionItems ALTER COLUMN MorningBefore   BIT NULL;
    IF EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'MorningAfter'     AND Object_ID = Object_ID(N'dbo.PrescriptionItems'))
        ALTER TABLE dbo.PrescriptionItems ALTER COLUMN MorningAfter    BIT NULL;
    IF EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'AfternoonBefore'  AND Object_ID = Object_ID(N'dbo.PrescriptionItems'))
        ALTER TABLE dbo.PrescriptionItems ALTER COLUMN AfternoonBefore BIT NULL;
    IF EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'AfternoonAfter'   AND Object_ID = Object_ID(N'dbo.PrescriptionItems'))
        ALTER TABLE dbo.PrescriptionItems ALTER COLUMN AfternoonAfter  BIT NULL;
    IF EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'NightBefore'      AND Object_ID = Object_ID(N'dbo.PrescriptionItems'))
        ALTER TABLE dbo.PrescriptionItems ALTER COLUMN NightBefore     BIT NULL;
    IF EXISTS(SELECT 1 FROM sys.columns WHERE Name = N'NightAfter'       AND Object_ID = Object_ID(N'dbo.PrescriptionItems'))
        ALTER TABLE dbo.PrescriptionItems ALTER COLUMN NightAfter      BIT NULL;
END
", con))
            {
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }


        //public int InsertPrescription(
        //    string hospitalCode,
        //    int patientId,
        //    DateTime visitDate,
        //    int? bpSys,
        //    int? bpDia,
        //    int? pulse,
        //    decimal? weight,
        //    string notes,
        //    string diagnosis,
        //    int? followUpDays, string opdMedicine)
        //{
        //    string dbName = GetSafeDbName(hospitalCode);
        //    using (var con = new SqlConnection(BuildConnToDb(dbName)))
        //    using (var cmd = new SqlCommand(@"
        //    INSERT INTO dbo.Prescriptions 
        //        (PatientId, VisitDate, BP_Sys, BP_Dia, Pulse, Weight, Notes, Diagnosis, FollowUpDays)
        //    OUTPUT INSERTED.PrescriptionId
        //    VALUES 
        //        (@PatientId, @VisitDate, @BP_Sys, @BP_Dia, @Pulse, @Weight, @Notes, @Diagnosis, @FollowUpDays);
        //    ", con))
        //    {
        //        cmd.Parameters.AddWithValue("@PatientId", patientId);
        //        cmd.Parameters.AddWithValue("@VisitDate", visitDate == default ? DateTime.Now : visitDate);


        //        cmd.Parameters.AddWithValue("@BP_Sys", (object)bpSys ?? DBNull.Value);
        //        cmd.Parameters.AddWithValue("@BP_Dia", (object)bpDia ?? DBNull.Value);
        //        cmd.Parameters.AddWithValue("@Pulse", (object)pulse ?? DBNull.Value);
        //        cmd.Parameters.AddWithValue("@Weight", (object)weight ?? DBNull.Value);
        //        cmd.Parameters.AddWithValue("@Notes", (object)notes ?? DBNull.Value);
        //        cmd.Parameters.AddWithValue("@Diagnosis", (object)diagnosis ?? DBNull.Value);
        //        cmd.Parameters.AddWithValue("@FollowUpDays", (object)followUpDays ?? DBNull.Value);

        //        con.Open();
        //        return (int)cmd.ExecuteScalar();
        //    }
        //}
        public int InsertPrescription(
    string hospitalCode,
    int patientId,
    DateTime visitDate,
    int? bpSys, int? bpDia,
    int? pulse, decimal? weight,
    string notes, string diagnosis,
    int? followUpDays,
    string opdMedicine,
    string PastHistory,    // <--
    string Allergies       // <--
)
        {
            string dbName = GetSafeDbName(hospitalCode);
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(@"
        INSERT INTO dbo.Prescriptions 
            (PatientId, VisitDate, BP_Sys, BP_Dia, Pulse, Weight, Notes, Diagnosis, FollowUpDays, OPDMedicine, PastHistory, Allergies)
        OUTPUT INSERTED.PrescriptionId
        VALUES 
            (@PatientId, @VisitDate, @BP_Sys, @BP_Dia, @Pulse, @Weight, @Notes, @Diagnosis, @FollowUpDays, @OPDMedicine, @PastHistory, @Allergies);
    ", con))
            {
                cmd.Parameters.AddWithValue("@PatientId", patientId);
                cmd.Parameters.AddWithValue("@VisitDate", visitDate);
                cmd.Parameters.AddWithValue("@BP_Sys", (object)bpSys ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@BP_Dia", (object)bpDia ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Pulse", (object)pulse ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Weight", (object)weight ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Notes", string.IsNullOrWhiteSpace(notes) ? (object)DBNull.Value : notes);
                cmd.Parameters.AddWithValue("@Diagnosis", string.IsNullOrWhiteSpace(diagnosis) ? (object)DBNull.Value : diagnosis);
                cmd.Parameters.AddWithValue("@FollowUpDays", (object)followUpDays ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@OPDMedicine", string.IsNullOrWhiteSpace(opdMedicine) ? (object)DBNull.Value : opdMedicine);
                cmd.Parameters.AddWithValue("@PastHistory", string.IsNullOrWhiteSpace(PastHistory) ? (object)DBNull.Value : PastHistory);
                cmd.Parameters.AddWithValue("@Allergies", string.IsNullOrWhiteSpace(Allergies) ? (object)DBNull.Value : Allergies);

                con.Open();
                return (int)cmd.ExecuteScalar();
            }
        }


        // Additional methods for handling images
        private void EnsureImagesTable(string dbName)
        {
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(@"
            IF NOT EXISTS (SELECT * FROM sys.objects WHERE name = 'Images' AND type = 'U')
            BEGIN
                CREATE TABLE dbo.Images
                (
                    ImageId      INT IDENTITY(1,1) PRIMARY KEY,
                    HospitalCode NVARCHAR(50) NOT NULL,
                    FileName     NVARCHAR(200) NOT NULL,
                    FilePath     NVARCHAR(500) NOT NULL,
                    UploadDate   DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
                );
            END", con))
            {
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        // Other methods for image handling...
        // Method to insert image into the database
        public void InsertImage(string hospitalCode, string fileName, string filePath)
        {
            string dbName = GetSafeDbName(hospitalCode);
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(@"
            INSERT INTO dbo.Images (HospitalCode, FileName, FilePath)
            VALUES (@HospitalCode, @FileName, @FilePath)", con))
            {
                cmd.Parameters.AddWithValue("@HospitalCode", hospitalCode);
                cmd.Parameters.AddWithValue("@FileName", fileName);
                cmd.Parameters.AddWithValue("@FilePath", filePath);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        // Method to search for the latest patient
        public PatientDto SearchAndGetLatestPatient(string hospitalCode, string query)
        {
            string dbName = GetSafeDbName(hospitalCode);
            PatientDto patient = null;

            string sql = @"
        SELECT TOP 1
            Name, Phone, Age, Gender, Diagnosis, PastHistory, Allergies
        FROM dbo.Patients
        WHERE (Name LIKE @Query OR Phone LIKE @Query)
        ORDER BY VisitDate DESC, PatientId DESC;";

            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@Query", "%" + query + "%");
                con.Open();
                using (var reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        patient = new PatientDto
                        {
                            Name = reader["Name"] as string,
                            Phone = reader["Phone"] as string,
                            Age = reader["Age"] as int? ?? 0,
                            Gender = reader["Gender"] as string,
                            Diagnosis = reader["Diagnosis"] as string,
                            PastHistory = reader["PastHistory"] as string,
                            Allergies = reader["Allergies"] as string
                        };
                    }
                }
            }

            return patient;
        }

        // Method to insert or update patient details
        public int InsertOrUpdatePatient(string hospitalCode, int patientId, PatientDto patient)
        {
            string dbName = GetSafeDbName(hospitalCode);
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            {
                con.Open();

                if (patientId == 0)
                {
                    string insertSql = @"
                    INSERT INTO dbo.Patients 
                        (Name, Phone, Age, Gender, VisitDate, PastHistory, Allergies, FollowUpDays)
                    OUTPUT INSERTED.PatientId
                    VALUES (@Name, @Phone, @Age, @Gender, @VisitDate, @PastHistory, @Allergies, @FollowUpDays);";

                    using (var cmd = new SqlCommand(insertSql, con))
                    {
                        cmd.Parameters.AddWithValue("@Name", patient.Name);
                        cmd.Parameters.AddWithValue("@Phone", patient.Phone);
                        cmd.Parameters.AddWithValue("@Age", patient.Age);
                        cmd.Parameters.AddWithValue("@Gender", patient.Gender);
                        cmd.Parameters.AddWithValue("@VisitDate", patient.VisitDate == default ? DateTime.Now : patient.VisitDate);
                        cmd.Parameters.AddWithValue("@PastHistory", (object)patient.PastHistory ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@Allergies", (object)patient.Allergies ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@FollowUpDays", (object)patient.FollowUpDays ?? DBNull.Value);

                        return (int)cmd.ExecuteScalar(); // Return the new PatientId
                    }
                }
                else
                {
                    string updateSql = @"
                    UPDATE dbo.Patients SET
                        Name = @Name, Phone = @Phone, Age = @Age, Gender = @Gender,
                        VisitDate = @VisitDate, PastHistory = @PastHistory, Allergies = @Allergies, FollowUpDays = @FollowUpDays
                    WHERE PatientId = @PatientId;";

                    using (var cmd = new SqlCommand(updateSql, con))
                    {
                        cmd.Parameters.AddWithValue("@PatientId", patientId);
                        cmd.Parameters.AddWithValue("@Name", patient.Name);
                        cmd.Parameters.AddWithValue("@Phone", patient.Phone);
                        cmd.Parameters.AddWithValue("@Age", patient.Age);
                        cmd.Parameters.AddWithValue("@Gender", patient.Gender);
                        cmd.Parameters.AddWithValue("@VisitDate", patient.VisitDate);
                        cmd.Parameters.AddWithValue("@PastHistory", (object)patient.PastHistory ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@Allergies", (object)patient.Allergies ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@FollowUpDays", (object)patient.FollowUpDays ?? DBNull.Value);

                        cmd.ExecuteNonQuery();
                    }

                    return patientId; // Return the existing PatientId
                }
            }
        }

        public void InsertPrescriptionItem(
    string hospitalCode,
    int prescriptionId,
    string drugName,
    bool mb, bool ma, bool ab, bool aa, bool nb, bool na,
    int? days,
    string remarks)
        {
            string dbName = GetSafeDbName(hospitalCode);
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(@"
        INSERT INTO dbo.PrescriptionItems
        (PrescriptionId, DrugName, MorningBefore, MorningAfter, AfternoonBefore, AfternoonAfter, NightBefore, NightAfter, Days, Remarks)
        VALUES (@PrescriptionId, @DrugName, @MorningBefore, @MorningAfter, @AfternoonBefore, @AfternoonAfter, @NightBefore, @NightAfter, @Days, @Remarks);
    ", con))
            {
                cmd.Parameters.AddWithValue("@PrescriptionId", prescriptionId);


                if (string.IsNullOrWhiteSpace(drugName))
                    cmd.Parameters.AddWithValue("@DrugName", DBNull.Value);
                else
                    cmd.Parameters.AddWithValue("@DrugName", drugName);

                cmd.Parameters.AddWithValue("@MorningBefore", mb);
                cmd.Parameters.AddWithValue("@MorningAfter", ma);
                cmd.Parameters.AddWithValue("@AfternoonBefore", ab);
                cmd.Parameters.AddWithValue("@AfternoonAfter", aa);
                cmd.Parameters.AddWithValue("@NightBefore", nb);
                cmd.Parameters.AddWithValue("@NightAfter", na);

                cmd.Parameters.AddWithValue("@Days", (object)days ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Remarks", string.IsNullOrWhiteSpace(remarks) ? (object)DBNull.Value : remarks);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        // Method to get pending images
        public List<ImageModel> GetPendingImages(string hospitalCode)
        {
            List<ImageModel> images = new List<ImageModel>();
            string dbName = GetSafeDbName(hospitalCode);

            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(@"
            SELECT ImageId, FileName, FilePath, UploadDate
            FROM dbo.Images
            WHERE HospitalCode=@HospitalCode
            ORDER BY UploadDate DESC", con))
            {
                cmd.Parameters.AddWithValue("@HospitalCode", hospitalCode);
                con.Open();
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        images.Add(new ImageModel
                        {
                            ImageId = reader.GetInt32(0),
                            FileName = reader.GetString(1),
                            FilePath = reader.GetString(2),
                            UploadDate = reader.GetDateTime(3)
                        });
                    }
                }
            }

            return images;
        }

        // Method to delete an image
        public void DeleteImage(string hospitalCode, int imageId)
        {
            string filePath = GetImagePath(hospitalCode, imageId);
            if (File.Exists(filePath))
            {
                File.Delete(filePath);
            }

            using (var con = new SqlConnection(BuildConnToDb(hospitalCode)))
            using (var cmd = new SqlCommand(@"
            DELETE FROM dbo.Images 
            WHERE ImageId = @ImageId AND HospitalCode = @HospitalCode", con))
            {
                cmd.Parameters.AddWithValue("@ImageId", imageId);
                cmd.Parameters.AddWithValue("@HospitalCode", hospitalCode);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
        private string GetImagePath(string hospitalCode, int imageId)
        {
            string filePath = string.Empty;

            // Get the database connection for the hospital database
            using (var con = new SqlConnection(BuildConnToDb(hospitalCode)))
            using (var cmd = new SqlCommand(@"
        SELECT FilePath FROM dbo.Images WHERE ImageId = @ImageId", con))
            {
                // Add the ImageId parameter to the query
                cmd.Parameters.AddWithValue("@ImageId", imageId);
                con.Open();

                // Execute the query and get the file path
                filePath = (string)cmd.ExecuteScalar(); // Will return the file path as a string
            }

            return filePath; // Return the file path for the image
        }
        public DataSet GetPrescriptionForPrint(string hospitalCode, int prescriptionId)
        {
            string dbName = GetSafeDbName(hospitalCode);
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var da = new SqlDataAdapter(@"
        SELECT TOP 1 p.PrescriptionId, p.VisitDate, p.BP_Sys, p.BP_Dia, p.Pulse, p.Weight, p.Notes,
                pt.Name AS PatientName, pt.Age, pt.Gender, pt.Phone
        FROM dbo.Prescriptions p
        JOIN dbo.Patients pt ON pt.PatientId = p.PatientId
        WHERE p.PrescriptionId = @id;

        SELECT DrugName, MorningBefore, MorningAfter, AfternoonBefore, AfternoonAfter, NightBefore, NightAfter, Days, Remarks
        FROM dbo.PrescriptionItems
        WHERE PrescriptionId = @id
        ORDER BY ItemId;

        SELECT TOP 1 ClinicName, Phone, DoctorName, DegreeLine, RegNo, ExtraLine
        FROM dbo.ClinicSettings;
    ", con))
            {
                da.SelectCommand.Parameters.AddWithValue("@id", prescriptionId);
                var ds = new DataSet();
                da.Fill(ds);
                return ds;
            }
        }


        public PatientDto GetPatientById(string hospitalCode, int patientId)
        {
            string connStr = BuildConnectionString(hospitalCode); // same logic as you use elsewhere
            using (var con = new SqlConnection(connStr))
            {
                string sql = @"SELECT PatientId, Name, Phone, Age, Gender, PastHistory, Allergies, Diagnosis
                       FROM dbo.Patients
                       WHERE PatientId = @PatientId";

                using (var cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@PatientId", patientId);
                    con.Open();
                    using (var reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return new PatientDto
                            {
                                PatientId = Convert.ToInt32(reader["PatientId"]),
                                Name = reader["Name"].ToString(),
                                Phone = reader["Phone"].ToString(),
                                Age = Convert.ToInt32(reader["Age"]),
                                Gender = reader["Gender"].ToString(),
                                PastHistory = reader["PastHistory"].ToString(),
                                Allergies = reader["Allergies"].ToString(),
                                Diagnosis = reader["Diagnosis"].ToString()
                            };
                        }
                    }
                }
            }
            return null; // Not found
        }

        private string BuildConnectionString(string hospitalCode)
        {
            string safeCode = Regex.Replace(hospitalCode ?? "", @"[^A-Za-z0-9_\-]", "");
            return $@"Data Source=MAYURI_WAGH\SQLEXPRESS;Initial Catalog={safeCode}_Database;Integrated Security = True;";
        }

        // code for the certificate Fitness Certificate 

        private void EnsureMedicalFitnessTable(string dbName)
        {
            var sql = @"
        IF NOT EXISTS (SELECT * FROM sys.objects WHERE name = 'MedicalFitnessCertificate' AND type = 'U')
        BEGIN
            CREATE TABLE dbo.MedicalFitnessCertificate
            (
                CertificateId INT IDENTITY(1,1) PRIMARY KEY,
                PatientName NVARCHAR(100) NOT NULL,
                Age INT NULL, -- 'Male' / 'Female' / NULL
                Gender NVARCHAR(10) NULL,
                ExaminationDate DATE NOT NULL,
                FitnessType NVARCHAR(50) NOT NULL,
                CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
            );
        END";

            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(sql, con))
            {
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void EnsureMedicalFitnessProcs(string dbName)
        {
            var sql = @"
        -- Save (insert) procedure
        IF OBJECT_ID('dbo.sp_SaveMedicalFitnessCertificate','P') IS NULL
            EXEC('CREATE PROCEDURE dbo.sp_SaveMedicalFitnessCertificate AS BEGIN SET NOCOUNT ON; END');
        GO

        ALTER PROCEDURE dbo.sp_SaveMedicalFitnessCertificate
            @PatientName NVARCHAR(100),
            @Age INT = NULL,
            @Gender NVARCHAR(10) = NULL,
            @ExaminationDate DATE,
            @FitnessType NVARCHAR(50)
        AS
        BEGIN
            SET NOCOUNT ON;
            INSERT INTO dbo.MedicalFitnessCertificate
            (PatientName, Age, Gender, ExaminationDate, FitnessType)
            VALUES (@PatientName, @Age, @Gender, @ExaminationDate, @FitnessType);
            SELECT CAST(SCOPE_IDENTITY() AS INT) AS CertificateId;
        END
        GO

        -- Fetch by id (for RDLC)
        IF OBJECT_ID('dbo.sp_GetMedicalFitnessCertificateById','P') IS NULL
            EXEC('CREATE PROCEDURE dbo.sp_GetMedicalFitnessCertificateById AS BEGIN SET NOCOUNT ON; END');
        GO

        ALTER PROCEDURE dbo.sp_GetMedicalFitnessCertificateById
            @CertificateId INT
        AS
        BEGIN
            SET NOCOUNT ON;
            SELECT CertificateId, PatientName, Age, Gender, ExaminationDate, FitnessType
            FROM dbo.MedicalFitnessCertificate
            WHERE CertificateId = @CertificateId;
        END
        GO";

            // Split on GO and execute batches
            var batches = Regex.Split(sql, @"^\s*GO\s*$", RegexOptions.Multiline | RegexOptions.IgnoreCase);

            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            {
                con.Open();
                foreach (var batch in batches)
                {
                    var trimmed = batch.Trim();
                    if (string.IsNullOrEmpty(trimmed)) continue;

                    using (var cmd = new SqlCommand(trimmed, con))
                        cmd.ExecuteNonQuery();
                }
            }
        }

        public string GetCurrentHospitalCode()
        {
            // Assuming the hospital code is stored in the session
            var hospitalCode = "SHP001";

            if (string.IsNullOrWhiteSpace(hospitalCode))
                throw new InvalidOperationException("Hospital code not found in session.");

            return hospitalCode;
        }
        //this below is for illness certificate 
        public void EnsureIllnessCertificateTable(string dbName)
        {
            var sql = @"
    IF NOT EXISTS (SELECT * FROM sys.objects WHERE name = 'MedicalIllnessCertificate' AND type='U')
    BEGIN
        CREATE TABLE dbo.MedicalIllnessCertificate
        (
            CertificateId INT IDENTITY(1,1) PRIMARY KEY,
            PatientName NVARCHAR(100) NOT NULL,
            Age INT NULL,
            Gender NVARCHAR(10) NULL,
            ExaminationDate DATE NOT NULL,
            Illness NVARCHAR(300) NOT NULL,
            UnfitFrom DATE NOT NULL,
            UnfitTo DATE NOT NULL,
            ResumeDate DATE NULL,
            CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
        );
    END";
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(sql, con))
            {
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
        //this code is for addpaymentReceipt
        public void EnsurePaymentReceiptTable(string dbName)
        {
            // 1) if table not present -> create with latest structure
            var sql = @"
IF NOT EXISTS (SELECT * FROM sys.objects WHERE name = 'PaymentReceipt' AND type = 'U')
BEGIN
    CREATE TABLE dbo.PaymentReceipt
    (
        ReceiptId INT IDENTITY(1,1) PRIMARY KEY,
        PatientName NVARCHAR(100) NOT NULL,
        AgeSex NVARCHAR(50) NULL,
        Amount DECIMAL(18,2) NOT NULL,
        AmountWords NVARCHAR(300) NULL,
        ConsultationDate DATE NOT NULL,
        -- make it NULL here so we can add to existing tables safely
        CustomisedDate DATE NULL,
        CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
    );
END
ELSE
BEGIN
    -- 2) table exists: check if column is missing, then add it
    IF NOT EXISTS (
        SELECT 1
        FROM sys.columns
        WHERE Name = 'CustomisedDate'
          AND Object_ID = Object_ID('dbo.PaymentReceipt')
    )
    BEGIN
        ALTER TABLE dbo.PaymentReceipt
            ADD CustomisedDate DATE NULL;
    END
END
";
            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(sql, con))
            {
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        //this code is for AddReference 
        public void EnsureReferenceTextTable(string dbName)
        {
            var sql = @"
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ReferenceText' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.ReferenceText
    (
        Id INT IDENTITY(1,1) NOT NULL,
        ReferenceText NVARCHAR(MAX) NOT NULL,
        CONSTRAINT PK_ReferenceText PRIMARY KEY CLUSTERED (Id)
    );
END
ELSE
BEGIN
    -- Add Id column if missing
    IF NOT EXISTS (
        SELECT 1
        FROM sys.columns
        WHERE name = 'Id' AND object_id = OBJECT_ID('dbo.ReferenceText')
    )
    BEGIN
        ALTER TABLE dbo.ReferenceText
            ADD Id INT IDENTITY(1,1) NOT NULL;
    END

    -- Add ReferenceText column if missing
    IF NOT EXISTS (
        SELECT 1
        FROM sys.columns
        WHERE name = 'ReferenceText' AND object_id = OBJECT_ID('dbo.ReferenceText')
    )
    BEGIN
        ALTER TABLE dbo.ReferenceText
            ADD ReferenceText NVARCHAR(MAX) NOT NULL CONSTRAINT DF_ReferenceText DEFAULT(N'');
        -- drop default to avoid unintended future autofill
        DECLARE @dfname sysname;
        SELECT @dfname = d.name
        FROM sys.default_constraints d
        WHERE d.parent_object_id = OBJECT_ID('dbo.ReferenceText')
          AND d.parent_column_id = COLUMNPROPERTY(OBJECT_ID('dbo.ReferenceText'), 'ReferenceText', 'ColumnId');
        IF @dfname IS NOT NULL
        BEGIN
            DECLARE @sql NVARCHAR(400);
            SET @sql = N'ALTER TABLE dbo.ReferenceText DROP CONSTRAINT ' + QUOTENAME(@dfname) + N';';
            EXEC sys.sp_executesql @sql;
        END
    END

    -- Ensure primary key on Id
    IF NOT EXISTS (
        SELECT 1
        FROM sys.key_constraints
        WHERE [type] = 'PK'
          AND [parent_object_id] = OBJECT_ID('dbo.ReferenceText')
    )
    BEGIN
        ALTER TABLE dbo.ReferenceText
            ADD CONSTRAINT PK_ReferenceText PRIMARY KEY CLUSTERED (Id);
    END
END
";

            using (var con = new SqlConnection(BuildConnToDb(dbName)))
            using (var cmd = new SqlCommand(sql, con))
            {
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }


        //Add reference values 
        public class ReferenceTextRepository
        {
            private readonly string _connectionString;

            public ReferenceTextRepository(string connectionString)
            {
                _connectionString = connectionString;
            }

            /// <summary>
            /// Inserts a single value into dbo.ReferenceText(ReferenceText).
            /// Returns rows affected (1 on success).
            /// </summary>
            public int Save(ReferenceTextDto dto)
            {
                const string sql = @"
INSERT INTO dbo.ReferenceText (ReferenceText)
VALUES (@ReferenceText);
SELECT CAST(SCOPE_IDENTITY() AS INT);";

                using (var con = new SqlConnection(_connectionString))
                using (var cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.Add("@ReferenceText", SqlDbType.NVarChar, -1)
                       .Value = (object)(dto?.ReferenceText ?? string.Empty);

                    con.Open();
                    return Convert.ToInt32(cmd.ExecuteScalar()); // Returns the new ID
                }
            }

        }


    }

    public class FitnessRepository
    {
        private readonly Func<string, string> _buildConnToDb;
        private readonly Func<string, string> _getSafeDbName;

        public FitnessRepository(Func<string, string> buildConnToDbWrapper, Func<string, string> getSafeDbNameWrapper)
        {
            // buildConnToDbWrapper: dbName -> connectionString
            // getSafeDbNameWrapper: hospitalCode -> dbName
            _buildConnToDb = buildConnToDbWrapper;
            _getSafeDbName = getSafeDbNameWrapper;
        }

        public int Save(string hospitalCode, FitnessCertificateDto dto)
        {
            var dbName = _getSafeDbName(hospitalCode);
            using (var con = new SqlConnection(_buildConnToDb(dbName)))
            using (var cmd = new SqlCommand("dbo.sp_SaveMedicalFitnessCertificate", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@PatientName", dto.PatientName ?? (object)DBNull.Value);
                cmd.Parameters.AddWithValue("@Age", (object)dto.Age ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Gender", (object)dto.Gender ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@ExaminationDate", dto.ExaminationDate);
                cmd.Parameters.AddWithValue("@FitnessType", dto.FitnessType ?? (object)DBNull.Value);
                //cmd.Parameters.AddWithValue("@ResumeFromDate", dto.ResumeFromDate);

                con.Open();
                return Convert.ToInt32(cmd.ExecuteScalar()); // CertificateId
            }
        }

        public DataTable GetById(string hospitalCode, int certificateId)
        {
            var dt = new DataTable();
            var dbName = _getSafeDbName(hospitalCode);

            using (var con = new SqlConnection(_buildConnToDb(dbName)))
            using (var cmd = new SqlCommand("dbo.sp_GetMedicalFitnessCertificateById", con))
            using (var da = new SqlDataAdapter(cmd))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@CertificateId", certificateId);
                da.Fill(dt);
            }

            return dt;
        }
    }


    public class IllnessRepository
    {
        private readonly string _connectionString;

        public IllnessRepository(string connectionString)
        {
            _connectionString = connectionString;
        }

        public int Save(IllnessCertificateDto dto)
        {
            string sql = @"
        INSERT INTO dbo.MedicalIllnessCertificate
        (PatientName, Age, Gender, ExaminationDate, Illness, UnfitFrom, UnfitTo, ResumeDate)
        VALUES (@PatientName, @Age, @Gender, @ExaminationDate, @Illness, @UnfitFrom, @UnfitTo, @ResumeDate);
        SELECT CAST(SCOPE_IDENTITY() AS INT)";

            using (var con = new SqlConnection(_connectionString))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@PatientName", string.IsNullOrWhiteSpace(dto.PatientName) ? (object)DBNull.Value : dto.PatientName);
                cmd.Parameters.AddWithValue("@Age", (object)dto.Age ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Gender", string.IsNullOrWhiteSpace(dto.Gender) ? (object)DBNull.Value : dto.Gender);
                cmd.Parameters.AddWithValue("@ExaminationDate", dto.ExaminationDate);
                cmd.Parameters.AddWithValue("@Illness", string.IsNullOrWhiteSpace(dto.Illness) ? (object)DBNull.Value : dto.Illness);
                cmd.Parameters.AddWithValue("@UnfitFrom", dto.UnfitFrom);
                cmd.Parameters.AddWithValue("@UnfitTo", dto.UnfitTo);
                cmd.Parameters.AddWithValue("@ResumeDate", (object)dto.ResumeDate ?? DBNull.Value);



                con.Open();
                return Convert.ToInt32(cmd.ExecuteScalar());
            }
        }

        public DataTable GetById(int certificateId)
        {
            string sql = "SELECT * FROM dbo.MedicalIllnessCertificate WHERE CertificateId=@CertificateId";
            var dt = new DataTable();

            using (var con = new SqlConnection(_connectionString))
            using (var cmd = new SqlCommand(sql, con))
            using (var da = new SqlDataAdapter(cmd))
            {
                cmd.Parameters.AddWithValue("@CertificateId", certificateId);
                da.Fill(dt);
            }

            return dt;
        }


        

    }

    public class PaymentReceiptRepository
    {
        private readonly string _connectionString;

        public PaymentReceiptRepository(string connectionString)
        {
            _connectionString = connectionString;
        }

        public int Save(PaymentReceiptDto dto)
        {
            string sql = @"
INSERT INTO dbo.PaymentReceipt
    (PatientName, AgeSex, Amount, AmountWords, ConsultationDate,CustomisedDate)
VALUES
    (@PatientName, @AgeSex, @Amount, @AmountWords, @ConsultationDate,@CustomisedDate);
SELECT CAST(SCOPE_IDENTITY() AS INT);";

            using (var con = new SqlConnection(_connectionString))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@PatientName", dto.PatientName ?? (object)DBNull.Value);
                cmd.Parameters.AddWithValue("@AgeSex", dto.AgeSex ?? (object)DBNull.Value);
                cmd.Parameters.AddWithValue("@Amount", dto.Amount);
                cmd.Parameters.AddWithValue("@AmountWords", dto.AmountWords ?? (object)DBNull.Value);
                cmd.Parameters.AddWithValue("@ConsultationDate", dto.ConsultationDate);
                cmd.Parameters.AddWithValue("@CustomisedDate", dto.CustomisedDate);

                con.Open();
                return Convert.ToInt32(cmd.ExecuteScalar()); // returns new ReceiptId
            }
        }
    }

    public class ReferenceTextRepository
    {
        private readonly string _connectionString;

        public ReferenceTextRepository(string connectionString)
        {
            _connectionString = connectionString;
        }

        /// <summary>
        /// Inserts and returns the new identity Id.
        /// </summary>
        public int Save(ReferenceTextDto dto)
        {
            const string sql = @"
INSERT INTO dbo.ReferenceText (ReferenceText)
VALUES (@ReferenceText);
SELECT CAST(SCOPE_IDENTITY() AS INT);";

            using (var con = new SqlConnection(_connectionString))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@ReferenceText", SqlDbType.NVarChar, -1)
                   .Value = (object)(dto?.ReferenceText ?? string.Empty);

                con.Open();
                return Convert.ToInt32(cmd.ExecuteScalar());
            }
        }

        /// <summary>
        /// Fetches ReferenceText by Id (for RDLC).
        /// </summary>
        public string GetById(int id)
        {
            const string sql = @"SELECT ReferenceText FROM dbo.ReferenceText WHERE Id = @Id;";

            using (var con = new SqlConnection(_connectionString))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                con.Open();
                var obj = cmd.ExecuteScalar();
                return obj == null || obj == DBNull.Value ? string.Empty : obj.ToString();
            }
        }
    }


    public class PatientDto
    {
        public int PatientId { get; set; }
        public string Name { get; set; }
        public string Phone { get; set; }
        public int Age { get; set; }
        public string Gender { get; set; }
        //public DateTimeVisit VisitDate { get; set; }
        public DateTime VisitDate { get; set; } = DateTime.Now;


        public string Diagnosis { get; set; }
        public string PastHistory { get; set; }
        public string Allergies { get; set; }
        public string Prescription { get; set; }
        public int? FollowUpDays { get; set; }
    }

    public class ImageModel
    {
        public int ImageId { get; set; }
        public string FileName { get; set; }
        public string FilePath { get; set; }
        public DateTime UploadDate { get; set; }
    }

}