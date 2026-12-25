async function cargarActividades() {
    const lista = document.getElementById('actividades');
    const estado = document.getElementById('estado');

    try {
        const respuesta = await fetch('/api/actividades');

        if (!respuesta.ok) {
            throw new Error('Error al consultar la API');
        }

        const actividades = await respuesta.json();

        for (const actividad of actividades) {
            const elemento = document.createElement('li');

            elemento.textContent = actividad.nombre;
            lista.appendChild(elemento);
        }

        estado.textContent = `${actividades.length} actividades disponibles`;

    } catch (error) {
        estado.textContent = 'Error al cargar las actividades.';
        console.error(error);
    }
}

cargarActividades();