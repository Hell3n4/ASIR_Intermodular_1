(function () {
    'use strict'
    
    document.addEventListener('DOMContentLoaded', function() {
        var form = document.getElementById('formPractica');

        if (form) {
            form.addEventListener('submit', function (event) {
                // Si el formulario no es válido 
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                } else {
                    // SI TODO ES VÁLIDO
                    event.preventDefault(); // Evitamos envío al servidor inexistente
                    alert("✅ DATOS VALIDADOS\n\nEsto es una simulación de interfaz. El formulario ha pasado todas las reglas de validación de Bootstrap, pero no se enviarán datos al no existir un servidor.");
                    
                    form.reset();
                    form.classList.remove('was-validated'); 
                    return;
                }

                // Añadimos la clase de Bootstrap que activa los colores rojo/verde
                form.classList.add('was-validated');
            }, false);
        }
    });
})();