<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true"
    CodeBehind="CreatePrescription.aspx.cs"
    Inherits="Small_Hospital_Patient_Record_System.CreatePrescription" %>

<asp:Content ID="Head1" ContentPlaceHolderID="head" runat="server">
<style>
    :root{ --bg:#f6f8fb; --card:#fff; --text:#0b1220; --muted:#64748b; --border:#e5e7eb;
           --shadow:0 2px 8px rgba(0,0,0,.04); --primary:#0ea5e9; --ring:#bae6fd; }
    html,body{background:var(--bg)}
    .page-grid{max-width:1200px;margin:0 auto;padding:16px 8px 48px;
        display:grid;grid-template-columns:420px 1fr;gap:24px}
    @media(max-width:1024px){.page-grid{grid-template-columns:1fr}}

    .card{background:var(--card);border:1px solid var(--border);border-radius:14px;box-shadow:var(--shadow)}
    .card-hd{padding:14px 16px;border-bottom:1px solid #eef2f7;font-weight:700;color:#0f172a}
    .card-bd{padding:16px}

    /* left (scanned image) */
    .scan-wrap{display:flex;flex-direction:column;gap:12px}
    .scan-box{background:#fbfdff;border:1px dashed var(--border);border-radius:12px;
        min-height:320px;display:grid;place-items:center;overflow:hidden}
    .scan-box img{max-width:100%;max-height:100%}
    .file-caption{display:flex;justify-content:space-between;align-items:center;color:var(--muted)}
    .file-name{font-weight:600;color:var(--text)}

    .btn{display:inline-flex;gap:8px;align-items:center;justify-content:center;border:1px solid var(--border);
        background:#fff;color:#111827;border-radius:10px;padding:10px 14px;font-weight:600;cursor:pointer}
    .btn-primary{background:var(--primary);border-color:var(--primary);color:#fff}
    .btn-ghost{background:#f1f5f9}
    .btn:disabled{opacity:.6;cursor:not-allowed}
    .tiny{font-size:12px}
    .muted{color:var(--muted)}

    /* right (form) */
    .section{border:1px solid var(--border);border-radius:12px;margin-bottom:16px;overflow:hidden;background:#fff}
    .section-hd{padding:14px 16px;border-bottom:1px solid #eef2f7;font-weight:700}
    .section-bd{padding:14px 16px}
    .divider{height:1px;background:#eef2f7;margin:14px -16px}
    .row-title{font-weight:700;margin:6px 0 10px}

    .grid{display:grid;gap:12px}
    .cols-4{grid-template-columns:repeat(4,minmax(0,1fr))}
    .cols-6{grid-template-columns:repeat(6,minmax(0,1fr))}
    .cols-2{grid-template-columns:repeat(2,minmax(0,1fr))}
    @media(max-width:1024px){.cols-4,.cols-6{grid-template-columns:repeat(2,minmax(0,1fr))}}
    @media(max-width:680px){.cols-4,.cols-6,.cols-2{grid-template-columns:1fr}}

    label{font-size:12px;color:var(--muted);display:block;margin-bottom:6px}
    input,select,textarea{width:100%;padding:10px 12px;border:1px solid var(--border);border-radius:10px;outline:none;background:#fff}
    input:focus,select:focus,textarea:focus{box-shadow:0 0 0 3px var(--ring)}
    textarea{min-height:88px;resize:vertical}

    /* search bar */
    .search-card{background:#f8fbff;border:1px solid var(--border);border-radius:12px;padding:16px}
    .search-title{font-weight:700;margin-bottom:10px}
    .search-wrap{position:relative}
    .search-wrap input{padding-left:14px;padding-right:44px}
    .search-ico{position:absolute;right:14px;top:50%;transform:translateY(-50%);opacity:.6}

    /* medicines */
    .med-head{display:flex;justify-content:space-between;align-items:center}
    .med-box{border:1px solid var(--border);border-radius:10px;padding:12px;background:#fbfdff}
    .chips{display:flex;gap:10px;align-items:center}
    .chip{display:inline-flex;gap:6px;align-items:center}
    .rad{display:inline-flex;gap:8px;align-items:center}

    /* extra column for Preset */
    .med-row{display:grid;grid-template-columns:2fr 1fr 1.6fr 1.4fr 1.2fr .8fr auto;gap:10px;align-items:end}
    @media(max-width:900px){.med-row{grid-template-columns:1fr}}

    .med-list{margin-top:12px;border-top:1px dashed var(--border);padding-top:10px}
    .pill{display:flex;justify-content:space-between;align-items:center;border:1px solid var(--border);
        border-radius:10px;padding:10px 12px;margin-bottom:8px;background:#fff}
    .pill small{color:var(--muted)}
    .danger{color:#b91c1c;cursor:pointer}

    /* bottom actions */
    .form-actions{display:grid;grid-template-columns:1fr 1fr 1fr;gap:14px;margin-top:10px}
    @media(max-width:680px){.form-actions{grid-template-columns:1fr}}


    /* === UI relax pack === */
.page-grid{
  max-width: 1340px;          /* wider page */
  gap: 28px;                  /* more space between left & right panes */
  grid-template-columns: 380px 1fr;  /* slightly narrower image pane */
}

.section{ border-radius:16px }
.section-bd{ padding:20px 20px 24px }  /* more padding inside cards */
.grid{ gap:16px }                       /* larger gaps between fields */

label{ font-size:13px; font-weight:600 }
input,select,textarea{
  height: 44px;              /* larger touch target */
  font-size: 15px;
}
textarea{ min-height:110px } /* taller multi-line */

.search-card{ padding:20px }
.search-wrap input{ height:44px }
.btn{ height:44px; padding:0 16px; font-weight:700 }
.btn-ghost{ background:#f3f6fb }

.divider{ height:1px; background:#eef2f7; margin:18px -16px }

.med-box{ padding:16px }     /* more cushion around composer */
.med-row{
  grid-template-columns: 2.2fr 1.1fr 1.8fr 1.3fr 0.9fr auto; /* a bit looser */
  gap:14px;
}
@media (min-width:1200px){
  .med-row .wide{ grid-column: span 2 } /* make name field span 2 cols on large */
}
@media (max-width:900px){
  .med-row{ grid-template-columns:1fr } /* stack neatly on mobile */
  .med-row .wide{ grid-column: auto }
}

.pill{ padding:12px 14px; border-radius:12px }   /* nicer added rows */

/* New grid utilities so sections aren’t cramped */
.cols-3{ grid-template-columns: repeat(3, minmax(0,1fr)) }

</style>
</asp:Content>

<asp:Content ID="Head2" ContentPlaceHolderID="PageHeading" runat="server">
    Create prescription from scanned image
</asp:Content>

<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
<div class="page-grid">

    <!-- LEFT: Scanned image -->
    <section class="card">
        <div class="card-hd">Scanned Image</div>
        <div class="card-bd scan-wrap">
            <div id="scanBox" class="scan-box" aria-live="polite">
                <img id="scanImg" alt="Scanned image"
                     src="<%= ResolveUrl("~/Assets/img/placeholder-image.svg") %>">
            </div>
            <div class="file-caption">
                <div>
                    <div id="fileName" class="file-name">—</div>
                    <div id="fileDate" class="muted tiny">—</div>
                </div>
                <button type="button" class="btn" id="btnZoom">Zoom</button>
            </div>
        </div>
    </section>

    <!-- RIGHT: Exact form -->
    <section>
        <!-- Search by mobile/name -->
        <div class="search-card" style="margin-bottom:16px">
            <div class="search-title">Search by Mobile Number / Patient Name</div>
            <div class="search-wrap">
                <input id="srch" placeholder="Enter mobile number or patient name...">
                <svg class="search-ico" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <circle cx="11" cy="11" r="7"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                </svg>
            </div>
        </div>

        <!-- Patient Information -->
        <div class="section">
            <div class="section-hd">Patient Information</div>
            <div class="section-bd">
                <div class="grid cols-3">
                    <div><label>Patient Name</label><input id="pName" placeholder="Full name"></div>
                    <div>
                        <label>Gender</label>
                        <select id="pGender">
                            <option value="">Select</option><option>Male</option><option>Female</option><option>Other</option>
                        </select>
                    </div>
                    <div><label>Age</label><input id="pAge" type="number" min="0" max="130" placeholder="Age"></div>
                    <div><label>Phone</label><input id="pPhone" type="tel" maxlength="10" placeholder="9XXXXXXXXX"></div>
                </div>

                <div class="divider"></div>

                <div class="row-title">Vitals</div>
                <div class="grid cols-3">
                    <div><label>BP (mmHg)</label><input id="vBp" placeholder="120/80"></div>
                    <div><label>Pulse (/min)</label><input id="vPulse" type="number" placeholder="72"></div>
                    <div><label>SPO2 (%)</label><input id="vSpo2" type="number" placeholder="98"></div>
                    <div><label>Temperature (°F)</label><input id="vTemp" type="number" step="0.1" placeholder="98.6"></div>
                    <div><label>Height (cm)</label><input id="vHeight" type="number" placeholder="170"></div>
                    <div><label>Weight (kg)</label><input id="vWeight" type="number" placeholder="70"></div>
                </div>

                <div class="divider"></div>

                <div class="row-title">Complaints (by patient) <span class="muted">🎙️</span></div>
                <textarea id="pComplaints" placeholder="Patient's complaints and symptoms..."></textarea>

                <div class="divider"></div>

                <div class="grid cols-2">
                    <div>
                        <div class="row-title" style="margin-top:0">Past History</div>
                        <textarea id="pHistory" placeholder="Previous medical history..."></textarea>
                    </div>
                    <div>
                        <div class="row-title" style="margin-top:0">Allergies</div>
                        <textarea id="pAllergies" placeholder="Known allergies..."></textarea>
                    </div>
                </div>

                <div class="divider"></div>

                <!-- Medicines -->
                <div class="med-head">
                    <div class="row-title" style="margin:0">℞ Medicines</div>
                    <button type="button" id="btnAddMed" class="btn btn-ghost">+ Add Medicine</button>
                </div>

                <div class="med-box" style="margin-top:10px">
                    <!-- composer row (with Preset) -->
                    <div class="med-row" id="medComposer">
                        <div class="wide">
                            <label>Medicine Name</label>
                            <input id="medName" placeholder="Medicine name">
                        </div>
                        <div>
                            <label>Type</label>
                            <select id="medType">
                                <option>Tablet</option><option>Capsule</option><option>Syrup</option>
                                <option>Injection</option><option>Ointment</option>
                            </select>
                        </div>
                        <div class="wide">
                            <label>Preset</label>
                            <select id="ddlPreset" class="control"></select>
                            <div class="muted tiny" id="presetNote" style="margin-top:6px"></div>
                            <button type="button" id="btnSavePreset" class="btn btn-ghost" style="margin-top:8px;padding:6px 10px">＋ Save preset</button>
                        </div>
                        <div>
                            <label>Dosage Times</label>
                            <div class="chips">
                                <label class="chip"><input type="checkbox" id="doseM"> <span>M</span></label>
                                <label class="chip"><input type="checkbox" id="doseA"> <span>A</span></label>
                                <label class="chip"><input type="checkbox" id="doseN"> <span>N</span></label>
                            </div>
                        </div>
                        <div>
                            <label>Food Timing</label>
                            <div class="chips">
                                <label class="rad"><input type="radio" name="food" id="foodB" checked> <span>Before</span></label>
                                <label class="rad"><input type="radio" name="food" id="foodA"> <span>After</span></label>
                            </div>
                        </div>
                        <div>
                            <label>Quantity</label>
                            <input id="medQty" type="number" min="1" value="1">
                        </div>
                        <div>
                            <label>&nbsp;</label>
                            <button type="button" class="btn btn-primary" id="btnPushMed">Add</button>
                        </div>
                    </div>

                    <!-- added medicine list -->
                    <div id="medList" class="med-list"></div>
                </div>

                <div class="divider"></div>

                <!-- Investigations & Suggestions -->
                <div class="grid cols-2">
                    <div>
                        <div class="row-title" style="margin-top:0">Investigations</div>
                        <textarea id="investigations" placeholder="Required tests and investigations..."></textarea>
                    </div>
                    <div>
                        <div class="row-title" style="margin-top:0">Suggestions <span class="muted">🎙️</span></div>
                        <textarea id="suggestions" placeholder="Doctor's suggestions and advice (Marathi/English)..."></textarea>
                    </div>
                </div>

                <!-- bottom buttons -->
                <div class="form-actions">
                    <button type="button" id="btnSave"  class="btn btn-primary">Save Prescription</button>
                    <button type="button" id="btnPrint" class="btn">Print Prescription</button>
                    <button type="button" id="btnClear" class="btn">Clear Form</button>
                </div>
            </div>
        </div>
    </section>
</div>
</asp:Content>

<asp:Content ID="Foot" ContentPlaceHolderID="FooterScripts" runat="server">
<script>
    (function () {
        // --- image params from PendingImages.aspx ---
        const q = new URLSearchParams(location.search);
        const name = q.get("name") || "—";
        const date = q.get("date") || "—";
        const src = q.get("src");
        const ROOT = '<%= ResolveUrl("~/") %>';
    const PH   = '<%= ResolveUrl("~/Assets/img/placeholder-image.svg") %>';
        function resolveSrc(s) { if (!s) return PH; if (s.startsWith('~/')) return ROOT + s.slice(2); return s; }
        document.getElementById('fileName').textContent = name;
        document.getElementById('fileDate').textContent = date;
        document.getElementById('scanImg').src = resolveSrc(src);

        // zoom toggle
        (function () {
            const img = document.getElementById('scanImg'); let on = false;
            document.getElementById('btnZoom').addEventListener('click', () => {
                on = !on; img.style.maxWidth = on ? 'none' : '100%'; img.style.maxHeight = on ? 'none' : '100%';
                img.style.transform = on ? 'scale(1.2)' : 'none';
            });
        })();

        // ===== PRESETS (same as Add Patient) =====
        const DEFAULTS = {
            Tablet: [
                { id: 'tab-empty-m', label: '1 गोळी रोज सकाळी उपाशीपोटी', m: true, a: false, n: false, food: 'Before' },
                { id: 'tab-before-mn', label: '1 गोळी सकाळी नाष्ट्याआधी व संध्याकाळी जेवणाच्या आधी', m: true, a: false, n: true, food: 'Before' },
                { id: 'tab-after-m', label: '1 गोळी सकाळी नाष्ट्यानंतर', m: true, a: false, n: false, food: 'After' },
                { id: 'tab-after-mn', label: '1- गोळी सकाळी नाष्ट्यानंतर व 1 गोळी रात्री जेवणानंतर', m: true, a: false, n: true, food: 'After' },
                { id: 'tab-after-man', label: '1 गोळी सकाळी; 1 दुपारी; 1 रात्री — जेवणानंतर', m: true, a: true, n: true, food: 'After' },
                { id: 'tab-after-a', label: '1 गोळी दुपारी जेवणानंतर', m: false, a: true, n: false, food: 'After' },
                { id: 'tab-before-a', label: '1 गोळी दुपारी जेवणाच्या आधी', m: false, a: true, n: false, food: 'Before' },
                { id: 'tab-after-n', label: '1 गोळी रात्री जेवणानंतर', m: false, a: false, n: true, food: 'After' },
                { id: 'tab-before-n', label: '1 गोळी रात्री जेवणाच्या आधी', m: false, a: false, n: true, food: 'Before' }
            ],
            Capsule: [
                { id: 'cap-empty-m', label: '1 tablet रोज सकाळी उपाशीपोटी', m: true, a: false, n: false, food: 'Before' },
                { id: 'cap-before-mn', label: '1 tablet सकाळी नाष्ट्याआधी व संध्याकाळी जेवणाच्या आधी', m: true, a: false, n: true, food: 'Before' },
                { id: 'cap-after-m', label: '1 tablet सकाळी नाष्ट्यानंतर', m: true, a: false, n: false, food: 'After' },
                { id: 'cap-after-mn', label: '1- tablet सकाळी नाष्ट्यानंतर व 1 tablet रात्री जेवणानंतर', m: true, a: false, n: true, food: 'After' },
                { id: 'cap-after-man', label: '1 tablet सकाळी; 1 दुपारी; 1 रात्री — जेवणानंतर', m: true, a: true, n: true, food: 'After' },
                { id: 'cap-after-a', label: '1 tablet दुपारी जेवणानंतर', m: false, a: true, n: false, food: 'After' },
                { id: 'cap-before-a', label: '1 tablet दुपारी जेवणाच्या आधी', m: false, a: true, n: false, food: 'Before' },
                { id: 'cap-after-n', label: '1 tablet रात्री जेवणानंतर', m: false, a: false, n: true, food: 'After' },
                { id: 'cap-before-n', label: '1 tablet रात्री जेवणाच्या आधी', m: false, a: false, n: true, food: 'Before' }
            ],
            Syrup: []
        };
        // build Syrup defaults (2,2.5,3.5,4,5,6,6.5,7.5,10 ml)
        (function () {
            [2, 2.5, 3.5, 4, 5, 6, 6.5, 7.5, 10].forEach(v => {
                DEFAULTS.Syrup.push({ id: 'syr-' + String(v).replace('.', '_') + '-TDS', label: v + ' ml सकाळी, दुपारी, संध्याकाळी', m: true, a: true, n: true, food: 'After' });
                DEFAULTS.Syrup.push({ id: 'syr-' + String(v).replace('.', '_') + '-BID', label: v + ' ml सकाळी व संध्याकाळी', m: true, a: false, n: true, food: 'After' });
            });
        })();

        const STORE_KEY = 'rx_presets_v1';
        let custom = {}; try { custom = JSON.parse(localStorage.getItem(STORE_KEY) || '{}') || {}; } catch (e) { custom = {}; }

        function getPresets(type) { return (DEFAULTS[type] || []).concat((custom[type] || [])); }
        function saveCustom(type, p) {
            custom[type] = custom[type] || []; custom[type].push(p);
            localStorage.setItem(STORE_KEY, JSON.stringify(custom));
        }

        // composer elements
        const medName = document.getElementById('medName');
        const medType = document.getElementById('medType');
        const medQty = document.getElementById('medQty');
        const doseM = document.getElementById('doseM'), doseA = document.getElementById('doseA'), doseN = document.getElementById('doseN');
        const foodB = document.getElementById('foodB'), foodA = document.getElementById('foodA');
        const ddlPreset = document.getElementById('ddlPreset'), presetNote = document.getElementById('presetNote'), btnSavePreset = document.getElementById('btnSavePreset');
        const medList = document.getElementById('medList');

        function fillPresetOptions() {
            const type = medType.value || 'Tablet';
            ddlPreset.innerHTML = '<option value="">Select preset</option>';
            getPresets(type).forEach(p => {
                const o = document.createElement('option'); o.value = p.id; o.textContent = p.label; ddlPreset.appendChild(o);
            });
            presetNote.textContent = '';
        }
        function applyPresetById(id) {
            if (!id) { presetNote.textContent = ''; return; }
            const type = medType.value || 'Tablet';
            const p = getPresets(type).find(x => x.id === id); if (!p) return;
            doseM.checked = !!p.m; doseA.checked = !!p.a; doseN.checked = !!p.n;
            foodB.checked = p.food === 'Before'; foodA.checked = p.food === 'After';
            presetNote.textContent = p.label;
        }
        medType.addEventListener('change', fillPresetOptions);
        ddlPreset.addEventListener('change', () => applyPresetById(ddlPreset.value));
        btnSavePreset.addEventListener('click', () => {
            const type = medType.value || 'Tablet';
            const label = prompt('Name this preset:', presetNote.textContent || '');
            if (!label) return;
            const preset = { id: 'custom-' + Date.now(), label, m: doseM.checked, a: doseA.checked, n: doseN.checked, food: foodA.checked ? 'After' : 'Before' };
            saveCustom(type, preset); fillPresetOptions(); ddlPreset.value = preset.id; applyPresetById(preset.id);
        });

        function badge(txt) { return '<small class="muted">' + txt + '</small>'; }

        function addMedicine() {
            const name = (medName.value || '').trim();
            if (!name) { medName.focus(); medName.style.borderColor = '#ef4444'; setTimeout(() => medName.style.borderColor = '', 700); return; }
            const type = medType.value;
            const dose = [doseM.checked ? 'M' : '', doseA.checked ? 'A' : '', doseN.checked ? 'N' : ''].filter(Boolean).join('/');
            const food = foodA.checked ? 'After' : 'Before';
            const qty = Math.max(1, parseInt(medQty.value || '1', 10));
            let presetTxt = ''; if (ddlPreset.value) { const p = getPresets(type).find(x => x.id === ddlPreset.value); if (p) presetTxt = ' — ' + p.label; }

            const el = document.createElement('div');
            el.className = 'pill';
            el.innerHTML = '<div><b>' + name + '</b> ' + badge(type) + ' ' + (dose ? badge('Dose: ' + dose) : '') + ' ' + badge('Food: ' + food) + ' ' + badge('Qty: ' + qty) + (presetTxt ? ' <small class="muted">' + presetTxt + '</small>' : '') + '</div><div class="danger" title="Remove">✕</div>';
            el.querySelector('.danger').onclick = () => el.remove();
            medList.appendChild(el);

            // reset (keep type)
            medName.value = ''; doseM.checked = doseA.checked = doseN.checked = false; foodB.checked = true; foodA.checked = false;
            medQty.value = '1'; presetNote.textContent = ''; ddlPreset.value = '';
            medName.focus();
        }
        document.getElementById('btnPushMed').addEventListener('click', addMedicine);
        document.getElementById('btnAddMed').addEventListener('click', () => medName.focus());
        medName.addEventListener('keydown', e => { if (e.key === 'Enter') { e.preventDefault(); addMedicine(); } });

        // actions
        document.getElementById('btnSave').addEventListener('click', () => alert('Prescription saved (frontend demo).'));
        document.getElementById('btnPrint').addEventListener('click', () => window.print());
        document.getElementById('btnClear').addEventListener('click', () => {
            document.querySelectorAll('input,textarea,select').forEach(el => {
                if (el.type === 'checkbox' || el.type === 'radio') el.checked = el.name === 'food' ? (el.id === 'foodB') : false;
                else if (el.tagName === 'SELECT') el.selectedIndex = 0;
                else el.value = '';
            });
            medQty.value = '1'; medList.innerHTML = ''; fillPresetOptions();
        });

        // init
        fillPresetOptions();
    })();
</script>
</asp:Content>