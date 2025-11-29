using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Small_Hospital_Patient_Record_System.Business_Layer
{

    public class ReferenceTextDto
    {
        public int Id { get; set; }
        public string ReferenceText { get; set; }
    }
    public class Database
    {
        public string Code { get; set; }   
        public string Pin { get; set; }   

    }
    public class FitnessCertificateDto
    {
        public int CertificateId { get; set; }
        public string PatientName { get; set; }
        public int? Age { get; set; }
        public string Gender { get; set; }
        public DateTime? ExaminationDate { get; set; }
        public string FitnessType { get; set; }
        //public DateTime? ResumeFromDate { get; set; }
    }
    public class IllnessCertificateDto
    {
        public int CertificateId { get; set; }
        public string PatientName { get; set; }
        public int? Age { get; set; }
        public string Gender { get; set; }
        public DateTime ExaminationDate { get; set; }
        public string Illness { get; set; }
        public DateTime UnfitFrom { get; set; }
        public DateTime UnfitTo { get; set; }
        public DateTime? ResumeDate { get; set; }
    }
    public class PaymentReceiptDto
    {
        public int ReceiptId { get; set; }
        public string PatientName { get; set; }
        public string AgeSex { get; set; }
        public decimal Amount { get; set; }
        public string AmountWords { get; set; }
        public DateTime ConsultationDate { get; set; }
        public DateTime? CustomisedDate { get; set; }

    }


}


