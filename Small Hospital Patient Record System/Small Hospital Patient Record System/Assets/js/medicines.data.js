////// Array of medicines categorized by their types
////window.MEDICINE_LIST = [
////    // ============================
////    // TABLETS
////    // ============================
////    { name: "Aciloc RD", type: "Tablet" },
////    { name: "Aciloc RDBC", type: "Tablet" },
////    { name: "Angicam M", type: "Tablet" },
////    { name: "Augmentin Duo 625mg", type: "Tablet" },
////    { name: "Becozyme C Forte", type: "Tablet" },
////    { name: "Beplex forte", type: "Tablet" },
////    { name: "Bisoheart 2.5mg", type: "Tablet" },
////    { name: "Bisoheart 5mg", type: "Tablet" },
////    { name: "Bisoheart T 2.5mg", type: "Tablet" },
////    { name: "Bisoheart T 5mg", type: "Tablet" },
////    { name: "Calpol", type: "Tablet" },
////    { name: "Calpol 650mg", type: "Tablet" },
////    { name: "Cilniblu 10mg", type: "Tablet" },
////    { name: "Cilniblu 5mg", type: "Tablet" },
////    { name: "Cilniblu T", type: "Tablet" },
////    { name: "Ciplox TZ", type: "Tablet" },
////    { name: "Ciplox TZH", type: "Tablet" },
////    { name: "Diabiz 10mg", type: "Tablet" },
////    { name: "Diabiz 5mg", type: "Tablet" },
////    { name: "Diabiz M", type: "Tablet" },
////    { name: "Diabiz M Forte", type: "Tablet" },
////    { name: "Febrex Plus", type: "Tablet" },
////    { name: "Flex 150mg", type: "Tablet" },
////    { name: "Flucoril", type: "Tablet" },
////    { name: "Furic 40mg", type: "Tablet" },
////    { name: "ITflex 130mg", type: "Tablet" },
////    { name: "Levoflox 500mg", type: "Tablet" },
////    { name: "Levoflox 250mg", type: "Tablet" },
////    { name: "Macfast", type: "Tablet" },
////    { name: "Meryl Plus", type: "Tablet" },
////    { name: "Metrogyl 400mg", type: "Tablet" },
////    { name: "Monet LC", type: "Tablet" },
////    { name: "Moxiforce CV 625mg", type: "Tablet" },
////    { name: "Moxikind CV 625mg", type: "Tablet" },
////    { name: "Nebi 2.5mg", type: "Tablet" },
////    { name: "Nebi 5mg", type: "Tablet" },
////    { name: "Ondem MD", type: "Tablet" },
////    { name: "Paintrol 650mg", type: "Tablet" },
////    { name: "Rabenova 20mg", type: "Tablet" },
////    { name: "Rabekind 20mg", type: "Tablet" },
////    { name: "Ranidom O", type: "Tablet" },
////    { name: "Rifakem 200mg", type: "Tablet" },
////    { name: "Telmikind 20mg", type: "Tablet" },
////    { name: "Telmikind 40mg", type: "Tablet" },
////    { name: "Telmikind AM", type: "Tablet" },
////    { name: "Telmikind AMH", type: "Tablet" },
////    { name: "Teneblu DM 500mg", type: "Tablet" },
////    { name: "Teneblu DM 1mg", type: "Tablet" },
////    { name: "Teneblu M", type: "Tablet" },
////    { name: "Teneblu M Forte", type: "Tablet" },
////    { name: "Vomikind MD", type: "Tablet" },
////    { name: "Wikovax", type: "Tablet" },
////    { name: "Wikoryl", type: "Tablet" },
////    { name: "Xtan 20mg", type: "Tablet" },
////    { name: "Xtan 40mg", type: "Tablet" },
////    { name: "Xtan AM", type: "Tablet" },
////    { name: "Xtan AMH", type: "Tablet" },
////    { name: "Zyloric 100mg", type: "Tablet" },

////    // ============================
////    // SYRUPS
////    // ============================
////    { name: "Asthakind DX", type: "Syrup" },
////    { name: "Augmentin DDS", type: "Syrup" },
////    { name: "Augmentin Duo", type: "Syrup" },
////    { name: "Biocold", type: "Syrup" },
////    { name: "Brozedex", type: "Syrup" },
////    { name: "Cocof DC", type: "Syrup" },
////    { name: "Febrex Plus", type: "Syrup" },
////    { name: "Febrex Plus DS", type: "Syrup" },
////    { name: "Fincof", type: "Syrup" },
////    { name: "Kofstem D", type: "Syrup" },
////    { name: "Matrogyl", type: "Syrup" },
////    { name: "Moxiforce CV", type: "Syrup" },
////    { name: "Moxiforce CV Forte", type: "Syrup" },
////    { name: "Moxikind CV", type: "Syrup" },
////    { name: "Moxikind CV Forte", type: "Syrup" },
////    { name: "Omitus AM", type: "Syrup" },
////    { name: "Omikind", type: "Syrup" },
////    { name: "Ondem", type: "Syrup" },
////    { name: "Paincold", type: "Syrup" },
////    { name: "Pazocain Gel", type: "Syrup" },
////    { name: "Rapitus", type: "Syrup" },
////    { name: "Rapitus Plus", type: "Syrup" },
////    { name: "Tusq DX", type: "Syrup" },
////    { name: "Wikoryl", type: "Syrup" },
////    { name: "Wikoryl DS", type: "Syrup" },

////    // ============================
////    // CAPSULES
////    // ============================
////    { name: "Blupraz D", type: "Capsule" },
////    { name: "Mego XL", type: "Capsule" },
////    { name: "Minicyclin 100mg", type: "Capsule" },
////    { name: "Nudoxy 100mg", type: "Capsule" },
////    { name: "Pan D", type: "Capsule" },
////    { name: "Rabekind DSR", type: "Capsule" },
////    { name: "Rabenova DSR", type: "Capsule" },
////    { name: "R RD", type: "Capsule" },

////    // ============================
////    // NASAL SPRAYS
////    // ============================
////    { name: "Mecobis SL", type: "Nasal Spray" },
////    { name: "Naso B12 Nasal Spray", type: "Nasal Spray" },
////    { name: "Neuronlife MD3", type: "Nasal Spray" },

////    // ============================
////    // CREAMS
////    // ============================
////    { name: "Bitadine Cream", type: "Cream" },
////    { name: "Fucidine Cream", type: "Cream" },
////    { name: "Muriact Cream", type: "Cream" }
////];
