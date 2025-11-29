<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true" CodeBehind="Settings.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.Settings" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        :root{
            --bg:#f2f8ff;          /* page tint */
            --text:#0f172a;        /* slate-900 */
            --muted:#475569;       /* slate-600 */
            --card:#ffffff;
            --border:#e2e8f0;      /* slate-200 */
            --ring:#93c5fd;        /* blue-300 */
            --primary:#0ea5e9;     /* sky-500 */
            --primary-600:#0284c7; /* sky-600 */
            --success:#16a34a;     /* green-600 */
            --danger:#dc2626;      /* red-600 */
            --shadow:0 10px 24px rgba(2,8,23,.06);
            --radius:14px;
        }

        body{ background:var(--bg); color:var(--text); }

        /* Layout container under your page title bar */
        .settings-shell{ padding:24px; }

        /* Section / card */
        .card{
            background:var(--card);
            border:1px solid var(--border);
            border-radius:var(--radius);
            box-shadow:var(--shadow);
            padding:24px;
            margin-bottom:22px;
        }
        .card h3{
            font-size:20px;
            margin:0 0 16px 0;
            font-weight:700;
            letter-spacing:.2px;
        }
        .sub{
            color:var(--muted);
            font-size:13.5px;
            margin-top:6px;
        }

        /* Grid for fields */
        .grid{
            display:grid;
            gap:16px;
        }
        .grid-2{ grid-template-columns: 1fr auto; align-items:end; }
        .grid-3{ grid-template-columns: repeat(3,1fr); gap:18px; }
        @media (max-width: 900px){
            .grid-2, .grid-3{ grid-template-columns: 1fr; }
        }

        /* Field */
        .field label{
            display:block; font-size:14px; font-weight:600; margin-bottom:8px;
        }
        .textbox{
            width:100%;
            background:#fff;
            border:1px solid var(--border);
            padding:12px 14px;
            border-radius:10px;
            font-size:14px;
            outline:none;
            transition:border .15s, box-shadow .15s;
        }
        .textbox:focus{
            border-color:var(--ring);
            box-shadow:0 0 0 4px rgba(147,197,253,.35);
        }
        .inline-note{
            font-size:12.5px; color:var(--muted); margin-top:6px;
        }

        /* Buttons */
        .btn{
            display:inline-flex; align-items:center; gap:8px;
            padding:10px 14px; border-radius:10px; border:1px solid var(--border);
            background:#fff; cursor:pointer; font-weight:600; font-size:14px;
            transition:transform .06s ease, box-shadow .15s ease, border-color .15s ease;
        }
        .btn:hover{ box-shadow:0 6px 16px rgba(2,8,23,.08); }
        .btn:active{ transform:translateY(1px); }
        .btn.primary{
            background:var(--primary); color:#fff; border-color:transparent;
        }
        .btn.primary:hover{ background:var(--primary-600); }

        /* Icon button */
        .btn.icon{
            padding:10px 16px;
        }

        /* App info list */
        .info-list{ margin:8px 0 0 0; }
        .info-row{
            display:grid; grid-template-columns: 220px 1fr; border-top:1px dashed var(--border);
            padding:12px 0; font-size:14px; align-items:center;
        }
        .info-row:first-child{ border-top:none; padding-top:0; }
        .pill{
            display:inline-flex; align-items:center; gap:6px;
            border-radius:999px; padding:6px 10px; font-weight:600; font-size:12px;
        }
        .pill.ok{ background:rgba(22,163,74,.1); color:var(--success); }
        .pill.offline{ background:rgba(2,132,199,.1); color:var(--primary-600); }

        /* Top status badge (right side of header bar in your screenshot) */
        .app-status{
            display:inline-flex; align-items:center; gap:8px;
            background:#fff; border:1px solid var(--border); padding:6px 12px;
            border-radius:999px; font-size:13px; color:var(--muted);
        }

        /* Toast */
        .toast{
            position:fixed; right:20px; bottom:20px; background:#111827; color:#fff;
            padding:12px 16px; border-radius:10px; box-shadow:var(--shadow); opacity:0;
            transform:translateY(8px); transition:opacity .2s, transform .2s;
            z-index:9999; font-size:14px;
        }
        .toast.show{ opacity:1; transform:translateY(0); }
        .toast.success{ background:#065f46; }  /* emerald-800 */
        .toast.error{ background:#7f1d1d; }    /* rose-900 */

        /* Left nav active (if you can add a class on the Settings link) */
        .nav a.active,
        #navSettings.active{
            background:var(--primary);
            color:#fff !important;
            border-radius:10px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="PageHeading" runat="server">
    <div style="display:flex; justify-content:flex-end; align-items:center; gap:12px;">
        <span class="app-status"><span style="width:8px; height:8px; background:#9ca3af; border-radius:999px;"></span> Offline • Local DB</span>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="settings-shell">

        <!-- Scan Folder Configuration -->
        <div class="card">
            <h3>Scan Folder Configuration</h3>

            <div class="grid grid-2">
                <div class="field">
                    <label for="txtScanPath">Scan Folder Path</label>
                    <input id="txtScanPath" class="textbox" type="text" value="C:\HospitalScans\Incoming" />
                    <div class="inline-note">Folder where scanned images are automatically saved</div>
                </div>

                <div style="display:flex; gap:10px; justify-content:flex-start;">
                    <button type="button" class="btn icon" id="btnBrowseScan">
                        <span style="font-size:16px;">📁</span> Browse
                    </button>
                </div>
            </div>

            <!-- hidden directory picker (webkit) -->
            <input id="dirPickerScan" type="file" webkitdirectory directory style="display:none;" />
        </div>

        <!-- Backup Configuration -->
        <div class="card">
            <h3>Backup Configuration</h3>

            <div class="grid grid-2">
                <div class="field">
                    <label for="txtBackupPath">Backup Location</label>
                    <input id="txtBackupPath" class="textbox" type="text" value="C:\HospitalBackups\Database" />
                    <div class="inline-note">Location where database backups will be stored</div>
                </div>

                <div style="display:flex; gap:10px; justify-content:flex-start;">
                    <button type="button" class="btn icon" id="btnBrowseBackup">
                        <span style="font-size:16px;">📁</span> Browse
                    </button>
                </div>
            </div>

            <input id="dirPickerBackup" type="file" webkitdirectory directory style="display:none;" />
        </div>

        <!-- Security Settings -->
        <div class="card">
            <h3>Security Settings</h3>
            <div class="grid grid-3">
                <div class="field">
                    <label for="txtPinCurrent">Current PIN</label>
                    <input id="txtPinCurrent" class="textbox" type="password" placeholder="Enter current PIN" />
                </div>
                <div class="field">
                    <label for="txtPinNew">New PIN</label>
                    <input id="txtPinNew" class="textbox" type="password" placeholder="Enter new PIN" />
                </div>
                <div class="field">
                    <label for="txtPinConfirm">Confirm New PIN</label>
                    <input id="txtPinConfirm" class="textbox" type="password" placeholder="Confirm new PIN" />
                </div>
            </div>
            <div class="inline-note">Leave PIN fields empty if you don't want to change your PIN</div>
            <div style="margin-top:14px;">
                <button type="button" class="btn primary" id="btnSavePin">Save</button>
            </div>
        </div>

        <!-- Application Information -->
        <div class="card">
            <h3>Application Information</h3>
            <div class="info-list">
                <div class="info-row"><div>Version</div><div>1.0.0</div></div>
                <div class="info-row">
                    <div>Database Status</div>
                    <div><span class="pill ok">Connected (Local)</span></div>
                </div>
                <div class="info-row"><div>Total Patients</div><div>5</div></div>
                <div class="info-row"><div>Total Visits</div><div>3</div></div>
                <div class="info-row"><div>Pending Images</div><div>3</div></div>
            </div>
        </div>

    </div>

    <!-- simple toast -->
    <div id="toast" class="toast" role="status" aria-live="polite"></div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterScripts" runat="server">
     <script>
        // mark Settings as active in your sidebar if element exists
        try {
            var navSettings = document.getElementById('navSettings');
            if (navSettings) navSettings.classList.add('active');
        } catch(e){}

        // Helpers
        const toastEl = document.getElementById('toast');
        function showToast(msg, type){ // type: success | error | (default)
            toastEl.className = 'toast ' + (type || '');
            toastEl.textContent = msg;
            requestAnimationFrame(() => toastEl.classList.add('show'));
            setTimeout(() => toastEl.classList.remove('show'), 2200);
        }

        // Fake folder browsing with directory input (Chrome/Edge)
        const dirPickerScan = document.getElementById('dirPickerScan');
        const dirPickerBackup = document.getElementById('dirPickerBackup');

        document.getElementById('btnBrowseScan').addEventListener('click', () => dirPickerScan.click());
        document.getElementById('btnBrowseBackup').addEventListener('click', () => dirPickerBackup.click());

        dirPickerScan.addEventListener('change', (e) => {
            // We cannot read actual folder path on web securely; hint the first file's path name.
            document.getElementById('txtScanPath').value = 'Selected folder…';
        });
        dirPickerBackup.addEventListener('change', (e) => {
            document.getElementById('txtBackupPath').value = 'Selected folder…';
        });

        // Button actions (wire to backend later)
        document.getElementById('btnTestScan').addEventListener('click', () => {
            // TODO: call your API to test path access
            showToast('Scan folder access OK', 'success');
        });
        document.getElementById('btnTestBackup').addEventListener('click', () => {
            showToast('Backup location reachable', 'success');
        });
        document.getElementById('btnCreateBackup').addEventListener('click', () => {
            // TODO: call your API to start backup
            showToast('Backup started…', '');
        });
        document.getElementById('btnSavePin').addEventListener('click', () => {
            const p1 = document.getElementById('txtPinNew').value.trim();
            const p2 = document.getElementById('txtPinConfirm').value.trim();
            if (p1 && p1 === p2){
                // TODO: POST to API
                showToast('PIN updated', 'success');
                document.getElementById('txtPinCurrent').value='';
                document.getElementById('txtPinNew').value='';
                document.getElementById('txtPinConfirm').value='';
            } else if (p1 || p2){
                showToast('New PIN and Confirm do not match', 'error');
            } else {
                showToast('Nothing to change', '');
            }
        });
     </script>
</asp:Content>
