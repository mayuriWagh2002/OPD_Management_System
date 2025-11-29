<%@ Page Title="Pending Images" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true" CodeBehind="PendingImages.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.PendingImages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        :root {
            --bg-color: #f6f8fb;
            --card-bg: #ffffff;
            --border-color: #e5e7eb;
            --text-primary: #1e293b;
            --text-muted: #64748b;
            --primary-blue: #3b82f6;
            --primary-blue-light: #eff6ff;
            --danger-red: #ef4444;
            --danger-red-hover: #dc2626;
            --shadow: 0 4px 6px -1px rgba(0,0,0,0.1), 0 2px 4px -2px rgba(0,0,0,0.1);
            --font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        }

        body {
            background-color: var(--bg-color);
            font-family: var(--font-family);
            color: var(--text-primary);
        }

        .pi-grid {
            display: grid;
            grid-template-columns: 320px 1fr 320px;
            gap: 24px;
            padding: 24px;
            max-width: 1600px;
            margin: 0 auto;
        }

        .pane {
            background-color: var(--card-bg);
            border-radius: 12px;
            box-shadow: var(--shadow);
            border: 1px solid var(--border-color);
            display: flex;
            flex-direction: column;
        }

        .pane-hd {
            padding: 16px;
            border-bottom: 1px solid var(--border-color);
            font-weight: 600;
            font-size: 1rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .pane-bd {
            padding: 16px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        /* Left Pane: Image List */
        .image-list-wrap {
            overflow-y: auto;
            height: calc(100vh - 200px); /* Adjust height as needed */
        }
        
        .usage-text {
            font-size: 0.8rem;
            color: var(--text-muted);
            font-weight: normal;
        }

        .image-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px;
            border-radius: 8px;
            cursor: pointer;
            border: 1px solid transparent;
            transition: background-color 0.2s, border-color 0.2s;
        }

        .image-item:hover {
            background-color: #f8fafc;
        }

        .image-item.active {
            background-color: var(--primary-blue-light);
            border-color: var(--primary-blue);
        }

        .image-item .icon {
            flex-shrink: 0;
            width: 32px;
            height: 32px;
            color: var(--primary-blue);
        }

        .image-item .details {
            overflow: hidden;
        }

        .image-item .name {
            font-weight: 500;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .image-item .date {
            font-size: 0.8rem;
            color: var(--text-muted);
        }

        /* Center Pane: Image Preview */
        .preview-controls {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 0.9rem;
            color: var(--text-muted);
        }
        .preview-controls button {
            background: none;
            border: 1px solid var(--border-color);
            border-radius: 6px;
            cursor: pointer;
            padding: 4px;
            display: grid;
            place-items: center;
        }
         .preview-controls button:hover {
            background-color: #f8fafc;
        }
        .preview-wrap {
            flex-grow: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: #f1f5f9;
            border-radius: 8px;
            overflow: hidden;
            min-height: 400px;
        }
        .preview-img {
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
        }
         .placeholder-icon {
            width: 64px;
            height: 64px;
            color: #94a3b8;
        }

        /* Right Pane: Actions */
        .actions-wrap {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        .sel-info .label {
            font-size: 0.9rem;
            color: var(--text-muted);
            margin-bottom: 4px;
        }
        .sel-info .name {
            font-weight: 600;
            word-break: break-all;
        }
        .sel-info .date {
            font-size: 0.9rem;
            color: var(--text-muted);
        }
        .btn {
            display: block;
            width: 100%;
            padding: 12px;
            font-size: 1rem;
            font-weight: 500;
            border-radius: 8px;
            border: none;
            cursor: pointer;
            text-align: center;
            transition: background-color 0.2s, color 0.2s;
        }

        .btn-primary {
            background-color: var(--primary-blue);
            color: white;
        }
         .btn-primary:hover:not(:disabled) {
            background-color: #2563eb;
        }

        .btn-danger {
            background-color: #fee2e2;
            color: var(--danger-red);
        }
        .btn-danger:hover:not([disabled]) {
            background-color: var(--danger-red);
            color: white;
        }

        .btn:disabled {
            background-color: #e2e8f0;
            color: #94a3b8;
            cursor: not-allowed;
        }

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeading" runat="server">
    Pending Images
    <span style="font-size: 0.9rem; color: var(--text-muted); font-weight: normal; margin-left: 8px;">Process scanned images and create visits</span>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div style="width: 400px; margin: 20px auto; padding: 20px; background: #fff; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); display: flex; flex-direction: column; gap: 10px;">
    <asp:FileUpload ID="fuImage" runat="server" />
    <asp:Button ID="btnUpload" runat="server" Text="Upload Image" OnClick="btnUpload_Click" CssClass="btn btn-primary" />
</div>
    <div class="pi-grid" role="main">
        <div class="pane">
            <div class="pane-hd">
                <span>Images</span>
                <span id="usageBadge" class="usage-text">0/120 used</span>
            </div>
            <div class="pane-bd" style="padding: 8px;">
                <div class="image-list-wrap">
                    <asp:Panel ID="imageList" runat="server">
                        <div class="image-item" data-id="1" data-name="chest_xray_001.jpg" data-date="16 Dec" data-src="https://i.imgur.com/example-xray.jpg">
                            <div class="icon">
                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M2.25 15.75l5.159-5.159a2.25 2.25 0 013.182 0l5.159 5.159m-1.5-1.5l1.409-1.409a2.25 2.25 0 013.182 0l2.909 2.909m-18 3.75h16.5a1.5 1.5 0 001.5-1.5V6a1.5 1.5 0 00-1.5-1.5H3.75A1.5 1.5 0 002.25 6v12a1.5 1.5 0 001.5 1.5zm10.5-11.25h.008v.008h-.008V8.25zm.375 0a.375.375 0 11-.75 0 .375.375 0 01.75 0z" /></svg>
                            </div>
                            <div class="details">
                                <div class="name">chest_xray_001.jpg</div>
                                <div class="date">16 Dec</div>
                            </div>
                        </div>
                        <div class="image-item" data-id="2" data-name="blood_report_002.jpg" data-date="15 Dec" data-src="https://i.imgur.com/example-report.jpg">
                            <div class="icon">
                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m0 12.75h7.5m-7.5 3H12M10.5 2.25H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z" /></svg>
                            </div>
                            <div class="details">
                                <div class="name">blood_report_002.jpg</div>
                                <div class="date">15 Dec</div>
                            </div>
                        </div>
                        <div class="image-item" data-id="3" data-name="ecg_trace_003.jpg" data-date="14 Dec" data-src="https://i.imgur.com/example-ecg.jpg">
                            <div class="icon">
                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M3.75 3v11.25A2.25 2.25 0 006 16.5h2.25M3.75 3h-1.5m1.5 0h16.5m0 0h1.5m-1.5 0v11.25A2.25 2.25 0 0118 16.5h-2.25m-7.5 0h7.5m-7.5 0l-1 3m8.5-3l1 3m0 0l.5 1.5m-.5-1.5h-9.5m0 0l-.5 1.5M9 11.25l1.5 1.5L12 9.75l1.5 1.5L15 9.75" /></svg>
                            </div>
                            <div class="details">
                                <div class="name">ecg_trace_003.jpg</div>
                                <div class="date">14 Dec</div>
                            </div>
                        </div>
                        </asp:Panel>
                </div>
            </div>
        </div>

        <div class="pane">
            <div class="pane-hd">
                <span>Image Preview</span>
                <div class="preview-controls">
                    <span>100%</span>
                    <button type="button" aria-label="Zoom Out">
                       <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" viewBox="0 0 16 16"><path d="M10.027 1.027a.75.75 0 1 0-1.06-1.06l-8.25 8.25a.75.75 0 1 0 1.06 1.06l8.25-8.25Z"/><path d="M1.777 8.527a.75.75 0 1 0-1.06 1.06l4.5 4.5a.75.75 0 0 0 1.06 0l4.5-4.5a.75.75 0 0 0-1.06-1.06L6.5 12.19l-3.663-3.663Z"/></svg>
                    </button>
                    <button type="button" aria-label="Zoom In">
                       <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" viewBox="0 0 16 16"><path d="M.027 6.027a.75.75 0 1 0 1.06-1.06l4.5 4.5a.75.75 0 0 0 1.06 0l4.5-4.5a.75.75 0 0 0-1.06-1.06L6.5 8.19 2.813 4.5Z"/><path d="M1.777 14.027a.75.75 0 1 0-1.06-1.06l8.25-8.25a.75.75 0 1 0 1.06 1.06l-8.25 8.25Z"/></svg>
                    </button>
                </div>
            </div>
            <div class="pane-bd">
                <div class="preview-wrap">
                    <img id="imgPreview" class="preview-img" alt="Select an image to preview" style="display: none;" />
                    <div id="previewPlaceholder" class="placeholder-icon">
                         <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M2.25 15.75l5.159-5.159a2.25 2.25 0 013.182 0l5.159 5.159m-1.5-1.5l1.409-1.409a2.25 2.25 0 013.182 0l2.909 2.909m-18 3.75h16.5a1.5 1.5 0 001.5-1.5V6a1.5 1.5 0 00-1.5-1.5H3.75A1.5 1.5 0 002.25 6v12a1.5 1.5 0 001.5 1.5zm10.5-11.25h.008v.008h-.008V8.25zm.375 0a.375.375 0 11-.75 0 .375.375 0 01.75 0z" /></svg>
                    </div>
                </div>
            </div>
        </div>

        <div class="pane">
            <div class="pane-hd">Actions</div>
            <div class="pane-bd">
                <div class="actions-wrap">
                    <div class="sel-info">
                        <div class="label">Selected Image</div>
                        <div id="selName" class="name">—</div>
                        <div id="selDate" class="date"></div>
                    </div>
                    
                    <button id="btnCreatePrescription" class="btn btn-primary" disabled type="button">Create Prescription</button>
                    
                    <asp:Button ID="btnDeleteImage" runat="server" Text="Delete Image" CssClass="btn btn-danger" OnClick="btnDeleteImage_Click" Enabled="false" />
                    
                    <asp:HiddenField ID="selectedImageId" runat="server" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="FooterScripts" runat="server">
    <script>
        (function () {
            // Get references to DOM elements
            const imageListPanel = document.getElementById('<%= imageList.ClientID %>');
            const imgPreview = document.getElementById('imgPreview');
            const previewPlaceholder = document.getElementById('previewPlaceholder');

            const selName = document.getElementById('selName');
            const selDate = document.getElementById('selDate');
            const usageBadge = document.getElementById('usageBadge');

            const btnCreate = document.getElementById('btnCreatePrescription');
            // We get the rendered asp:Button which will have a different ID
            const btnDelete = document.getElementById('<%= btnDeleteImage.ClientID %>'); 
            
            const hiddenImageId = document.getElementById('<%= selectedImageId.ClientID %>');

            function updateUsage() {
                const count = imageListPanel.querySelectorAll('.image-item').length;
                const total = 120;
                usageBadge.textContent = `${count}/${total} used`;
            }

            function resetActions() {
                selName.textContent = '—';
                selDate.textContent = '';
                imgPreview.src = '';
                imgPreview.style.display = 'none';
                previewPlaceholder.style.display = 'block';

                btnCreate.disabled = true;
                btnDelete.disabled = true; // ASP.NET button is disabled via property

                hiddenImageId.value = '';

                document.querySelectorAll('.image-item').forEach(el => el.classList.remove('active'));
            }

            // Event listener for the whole image list panel
            imageListPanel.addEventListener('click', function (e) {
                const item = e.target.closest('.image-item');
                if (!item) return;

                // Remove active class from all items and add to the clicked one
                document.querySelectorAll('.image-item').forEach(el => el.classList.remove('active'));
                item.classList.add('active');

                // Get data from data-* attributes
                const id = item.getAttribute('data-id');
                const name = item.getAttribute('data-name');
                const date = item.getAttribute('data-date');
                const src = item.getAttribute('data-src');

                // Update UI elements
                selName.textContent = name;
                selDate.textContent = date;

                if (src) {
                    imgPreview.src = src;
                    imgPreview.style.display = 'block';
                    previewPlaceholder.style.display = 'none';
                } else {
                    resetActions();
                    return;
                }

                // Enable action buttons
                btnCreate.disabled = false;
                btnDelete.disabled = false;

                // Set hidden field value for server-side processing
                hiddenImageId.value = id;
            });

            // Initial state setup
            document.addEventListener('DOMContentLoaded', function () {
                updateUsage();
                resetActions();
            });

        })();
    </script>
</asp:Content>