using System;
using System.IO;
using System.Web.UI.WebControls;
using System.Collections.Generic;
using Small_Hospital_Patient_Record_System.Data_Layer;

namespace Small_Hospital_Patient_Record_System
{
    public partial class PendingImages : System.Web.UI.Page
    {
        DatabaseDB dal = new DatabaseDB();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadImages();
            }
        }

        // Upload image to server and DB
        protected void btnUpload_Click(object sender, EventArgs e)
        {
            string hospitalCode = "SHP001";
            if (string.IsNullOrEmpty(hospitalCode)) return;

            if (fuImage.HasFile)
            {
                string folder = Server.MapPath($"~/Uploads/{hospitalCode}/");
                if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);

                string filePath = Path.Combine(folder, fuImage.FileName);
                fuImage.SaveAs(filePath);

                // Save in dynamic hospital DB
                dal.InsertImage(hospitalCode, fuImage.FileName, $"~/Uploads/{hospitalCode}/{fuImage.FileName}");

                LoadImages(); // Refresh list
            }
        }

        // Load images from DB
        private void LoadImages()
        {
            string hospitalCode = "SHP001";
            if (string.IsNullOrEmpty(hospitalCode)) return;

            List<ImageModel> images = dal.GetPendingImages(hospitalCode);
            BindImages(images);
        }
        // Paste this helper function anywhere inside your PendingImages class
        private string GetIconSvgPathForFile(string fileName)
        {
            string extension = System.IO.Path.GetExtension(fileName).ToLower();
            switch (extension)
            {
                case ".jpg":
                case ".jpeg":
                case ".png":
                case ".gif":
                    // Image Icon
                    return "<path stroke-linecap='round' stroke-linejoin='round' d='M2.25 15.75l5.159-5.159a2.25 2.25 0 013.182 0l5.159 5.159m-1.5-1.5l1.409-1.409a2.25 2.25 0 013.182 0l2.909 2.909m-18 3.75h16.5a1.5 1.5 0 001.5-1.5V6a1.5 1.5 0 00-1.5-1.5H3.75A1.5 1.5 0 002.25 6v12a1.5 1.5 0 001.5 1.5zm10.5-11.25h.008v.008h-.008V8.25zm.375 0a.375.375 0 11-.75 0 .375.375 0 01.75 0z' />";
                case ".pdf":
                case ".doc":
                case ".docx":
                    // Document Icon
                    return "<path stroke-linecap='round' stroke-linejoin='round' d='M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m0 12.75h7.5m-7.5 3H12M10.5 2.25H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z' />";
                default:
                    // Generic/ECG style Icon
                    return "<path stroke-linecap='round' stroke-linejoin='round' d='M3.75 3v11.25A2.25 2.25 0 006 16.5h2.25M3.75 3h-1.5m1.5 0h16.5m0 0h1.5m-1.5 0v11.25A2.25 2.25 0 0118 16.5h-2.25m-7.5 0h7.5m-7.5 0l-1 3m8.5-3l1 3m0 0l.5 1.5m-.5-1.5h-9.5m0 0l-.5 1.5M9 11.25l1.5 1.5L12 9.75l1.5 1.5L15 9.75' />";
            }
        }

        // Bind images to panel
        // Replace your existing BindImages method with this one
        private void BindImages(List<ImageModel> images)
        {
            imageList.Controls.Clear();

            foreach (var img in images)
            {
                // Use LiteralControl to build the exact HTML structure needed by the CSS
                string itemHtml = $@"
            <div class='image-item' data-id='{img.ImageId}' data-name='{img.FileName}' data-date='{img.UploadDate:dd MMM}' data-src='{ResolveUrl(img.FilePath)}'>
                <div class='icon'>
                    <svg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 24 24' stroke-width='1.5' stroke='currentColor'>
                        {GetIconSvgPathForFile(img.FileName)}
                    </svg>
                </div>
                <div class='details'>
                    <div class='name'>{img.FileName}</div>
                    <div class='date'>{img.UploadDate:dd MMM}</div>
                </div>
            </div>";

                imageList.Controls.Add(new System.Web.UI.LiteralControl(itemHtml));
            }
        }


        // Delete selected image
        protected void btnDeleteImage_Click(object sender, EventArgs e)
        {
            string hospitalCode = "SHP001";
            if (string.IsNullOrEmpty(hospitalCode)) return;

            int imageId;
            if (int.TryParse(selectedImageId.Value, out imageId))
            {
                dal.DeleteImage(hospitalCode, imageId);
                LoadImages();
            }
        }
    }
}