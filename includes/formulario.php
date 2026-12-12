<section id="contacto">
    <div class="contact_form">
        <div class="formulario">
            <h1>Contacto</h1>
            <h3>Escríbenos y te responderemos lo antes posible</h3>

            <form action="guardar.php" method="POST">

                <p>
                    <label for="nombre">Nombre
                        <span class="obligatorio">*</span>
                    </label>
                    <input type="text" name="nombre" id="nombre" required
                        placeholder="Escribe tu nombre" class="fondoinput">
                </p>

                <p>
                    <label for="email">Email
                        <span class="obligatorio">*</span>
                    </label>
                    <input type="email" name="email" id="email" required
                        placeholder="Escribe tu email">
                </p>

                <p>
                    <label for="telefono">Teléfono</label>
                    <input type="tel" name="telefono" id="telefono"
                        placeholder="Escribe tu teléfono">
                </p>

                <p>
                    <label for="asunto">Asunto
                        <span class="obligatorio">*</span>
                    </label>
                    <input type="text" name="asunto" id="asunto" required
                        placeholder="Escribe un asunto">
                </p>

                <p>
                    <label for="mensaje">Mensaje
                        <span class="obligatorio">*</span>
                    </label>
                    <textarea name="mensaje" id="mensaje" required
                        placeholder="Deja aquí tu comentario..."></textarea>
                </p>

                <button type="submit" name="enviar_formulario" id="enviar">
                    <p>Enviar</p>
                </button>

                <p class="aviso">
                    <span class="obligatorio">*</span> Campos obligatorios
                </p>

            </form>
        </div>
    </div>
</section>