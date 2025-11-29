(function () {
    function byId(id) { return document.getElementById(id); }

    function populateDdl(selectEl, medicines) {
        if (!selectEl) return;

        // Clear existing options
        selectEl.innerHTML = '<option value="">-- Select Medicine --</option>';

        // Group medicines by type
        const groupedMeds = medicines.reduce((acc, med) => {
            if (!acc[med.type]) {
                acc[med.type] = [];
            }
            acc[med.type].push(med.name);
            return acc;
        }, {});

        // Loop through grouped medicines and create optgroup for each type
        for (const type in groupedMeds) {
            const optgroup = document.createElement('optgroup');
            optgroup.label = type;  // Set the label as the type (e.g., "Tablet", "Cream")

            groupedMeds[type].forEach(medicine => {
                const option = document.createElement('option');
                option.value = medicine;
                option.textContent = medicine;
                optgroup.appendChild(option);
            });

            selectEl.appendChild(optgroup); // Append the optgroup to the select
        }
    }

    // When the DOM is ready
    document.addEventListener('DOMContentLoaded', function () {
        const selectEl = byId('ddlMedName');
        const txtMedName = byId('txtMedName'); // Reference to the textbox

        // Populate dropdown with medicine list
        populateDdl(selectEl, window.MEDICINE_LIST);

        // Add event listener to update medicine textbox when a selection is made
        selectEl.addEventListener('change', function () {
            // Set the textbox value to the selected option's value
            txtMedName.value = selectEl.value;
        });
    });

})();
