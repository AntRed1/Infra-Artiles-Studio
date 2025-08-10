-- Creating INSERT statements for email_templates table
-- Table structure assumed: id (BIGINT), created_at (DATETIME), html_content (TEXT), subject (VARCHAR), template_name (VARCHAR), type (VARCHAR), updated_at (DATETIME)

INSERT INTO email_templates (id, created_at, html_content, subject, template_name, type, updated_at) VALUES
(1, '2025-06-04 22:54:14.530885', '<!DOCTYPE html>
<html>
<head>
    <meta charset=\"UTF-8\">
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">
    <style>
        body {
            font-family: \'Helvetica Neue\', \'Arial\', \'Verdana\', sans-serif;
            color: #333;
            line-height: 1.6;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .container {
            max-width: 600px;
            margin: 20px auto;
            padding: 20px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            background-color: #f9f9f9;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .header {
            background-color: #333333;
            color: white;
            padding: 20px;
            text-align: center;
            border-radius: 10px 10px 0 0;
        }
        .header img {
            max-width: 160px;
            height: auto;
            margin-bottom: 10px;
        }
        .content {
            padding: 25px;
            background-color: white;
            border-radius: 0 0 10px 10px;
        }
        .greeting {
            margin-bottom: 20px;
            font-size: 16px;
            font-weight: 500;
        }
        .field {
            margin-bottom: 20px;
        }
        .field-label {
            font-weight: bold;
            color: #444;
            display: flex;
            align-items: center;
        }
        .field-label::before {
            content: \'📷\';
            margin-right: 8px;
            font-size: 16px;
        }
        .field-value {
            margin: 5px 0 0 24px;
            color: #555;
        }
        .action-button {
            display: inline-block;
            padding: 12px 24px;
            margin-top: 20px;
            background-color: #e6b800;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            box-shadow: 0 2px 4px rgba(0,0,0,0.2);
            transition: background-color 0.3s ease, transform 0.2s ease;
        }
        .action-button:hover {
            background-color: #cc9900;
            transform: translateY(-2px);
        }
        .footer {
            text-align: center;
            margin-top: 25px;
            font-size: 12px;
            color: #777;
        }
        .footer a {
            color: #e6b800;
            text-decoration: none;
        }
        .footer a:hover {
            text-decoration: underline;
        }
        .social-media a {
            display: inline-block;
            margin: 0 8px;
            width: 32px;
            height: 32px;
            background-color: #333333;
            border-radius: 50%;
            text-align: center;
            line-height: 32px;
            transition: background-color 0.3s ease;
        }
        .social-media img {
            width: 20px;
            height: 20px;
            vertical-align: middle;
        }
        .social-media a:hover {
            background-color: #e6b800;
        }
        @media screen and (max-width: 600px) {
            .container {
                margin: 10px;
                padding: 15px;
            }
            .header {
                padding: 15px;
            }
            .header img {
                max-width: 120px;
            }
            .content {
                padding: 15px;
            }
            .action-button {
                padding: 10px 20px;
                font-size: 14px;
            }
            .social-media a {
                width: 28px;
                height: 28px;
                line-height: 28px;
            }
            .social-media img {
                width: 18px;
                height: 18px;
            }
        }
    </style>
</head>
<body>
    <div class=\"container\">
        <div class=\"header\">
            <img src=\"{{logoUrl}}\" alt=\"Artiles Photography Studio\">
            <h2>Nuevo Mensaje de Contacto</h2>
        </div>
        <div class=\"content\">
            <p class=\"greeting\">Estimado equipo de Artiles Photography Studio,</p>
            <p>Se ha recibido un nuevo mensaje de contacto a través del sitio web.</p>
            <div class=\"field\">
                <span class=\"field-label\">Nombre:</span>
                <p class=\"field-value\">{{name}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">Correo Electrónico:</span>
                <p class=\"field-value\">{{email}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">Teléfono:</span>
                <p class=\"field-value\">{{phone}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">Servicio de Interés:</span>
                <p class=\"field-value\">{{service}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">Mensaje:</span>
                <p class=\"field-value\">{{message}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">Fecha de Envío:</span>
                <p class=\"field-value\">{{createdAt}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">IP del Cliente:</span>
                <p class=\"field-value\">{{clientIp}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">User Agent:</span>
                <p class=\"field-value\">{{userAgent}}</p>
            </div>
            <a href=\"mailto:{{email}}\" class=\"action-button\">Responder al Cliente</a>
        </div>
        <div class=\"footer\">
            <p>Enviado desde Artiles Photography Studio</p>
            <p><a href=\"https://artilesphotography.com\">artilesphotography.com</a></p>
            <div class=\"social-media\">
                {{socialMediaLinks}}
            </div>
        </div>
    </div>
</body>
</html>', 'Notificación de nuevo mensaje de contacto para la empresa', 'CONTACT_MESSAGE_COMPANY', 'CONTACT_MESSAGE_COMPANY', '2025-06-04 22:54:14.530885'),
(2, '2025-06-04 22:54:14.530885', '<!DOCTYPE html>
<html>
<head>
    <meta charset=\"UTF-8\">
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">
    <style>
        body {
            font-family: \'Helvetica Neue\', \'Arial\', \'Verdana\', sans-serif;
            color: #333;
            line-height: 1.6;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .container {
            max-width: 600px;
            margin: 20px auto;
            padding: 20px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            background-color: #f9f9f9;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .header {
            background-color: #333333;
            color: white;
            padding: 20px;
            text-align: center;
            border-radius: 10px 10px 0 0;
        }
        .header img {
            max-width: 160px;
            height: auto;
            margin-bottom: 10px;
        }
        .content {
            padding: 25px;
            background-color: white;
            border-radius: 0 0 10px 10px;
        }
        .greeting {
            margin-bottom: 20px;
            font-size: 16px;
            font-weight: 500;
        }
        .field {
            margin-bottom: 20px;
        }
        .field-label {
            font-weight: bold;
            color: #444;
            display: flex;
            align-items: center;
        }
        .field-label::before {
            content: \'📷\';
            margin-right: 8px;
            font-size: 16px;
        }
        .field-value {
            margin: 5px 0 0 24px;
            color: #555;
        }
        .action-button {
            display: inline-block;
            padding: 12px 24px;
            margin-top: 20px;
            background-color: #e6b800;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            box-shadow: 0 2px 4px rgba(0,0,0,0.2);
            transition: background-color 0.3s ease, transform 0.2s ease;
        }
        .action-button:hover {
            background-color: #cc9900;
            transform: translateY(-2px);
        }
        .footer {
            text-align: center;
            margin-top: 25px;
            font-size: 12px;
            color: #777;
        }
        .footer a {
            color: #e6b800;
            text-decoration: none;
        }
        .footer a:hover {
            text-decoration: underline;
        }
        .social-media a {
            display: inline-block;
            margin: 0 8px;
            width: 32px;
            height: 32px;
            background-color: #333333;
            border-radius: 50%;
            text-align: center;
            line-height: 32px;
            transition: background-color 0.3s ease;
        }
        .social-media img {
            width: 20px;
            height: 20px;
            vertical-align: middle;
        }
        .social-media a:hover {
            background-color: #e6b800;
        }
        @media screen and (max-width: 600px) {
            .container {
                margin: 10px;
                padding: 15px;
            }
            .header {
                padding: 15px;
            }
            .header img {
                max-width: 120px;
            }
            .content {
                padding: 15px;
            }
            .action-button {
                padding: 10px 20px;
                font-size: 14px;
            }
            .social-media a {
                width: 28px;
                height: 28px;
                line-height: 28px;
            }
            .social-media img {
                width: 18px;
                height: 18px;
            }
        }
    </style>
</head>
<body>
    <div class=\"container\">
        <div class=\"header\">
            <img src=\"{{logoUrl}}\" alt=\"Artiles Photography Studio\">
            <h2>Confirmación de Mensaje</h2>
        </div>
        <div class=\"content\">
            <p class=\"greeting\">Estimado/a {{name}},</p>
            <p>Gracias por contactar con Artiles Photography Studio. Hemos recibido tu mensaje y te contactaremos pronto para discutir los detalles.</p>
            <div class=\"field\">
                <span class=\"field-label\">Servicio de Interés:</span>
                <p class=\"field-value\">{{service}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">Mensaje:</span>
                <p class=\"field-value\">{{message}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">Fecha de Envío:</span>
                <p class=\"field-value\">{{createdAt}}</p>
            </div>
            <a href=\"https://artilesphotography.com/contact\" class=\"action-button\">Contáctenos</a>
        </div>
        <div class=\"footer\">
            <p>Artiles Photography Studio</p>
            <p><a href=\"https://artilesphotography.com\">artilesphotography.com</a></p>
            <div class=\"social-media\">
                {{socialMediaLinks}}
            </div>
        </div>
    </div>
</body>
</html>', 'Confirmación de mensaje de contacto para el cliente', 'CONTACT_MESSAGE_CLIENT', 'CONTACT_MESSAGE_CLIENT', '2025-06-04 22:54:14.530885'),
(3, '2025-06-04 22:54:14.530885', '<!DOCTYPE html>
<html>
<head>
    <meta charset=\"UTF-8\">
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">
    <style>
        body {
            font-family: \'Helvetica Neue\', \'Arial\', \'Verdana\', sans-serif;
            color: #333;
            line-height: 1.6;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .container {
            max-width: 600px;
            margin: 20px auto;
            padding: 20px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            background-color: #f9f9f9;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .header {
            background-color: #333333;
            color: white;
            padding: 20px;
            text-align: center;
            border-radius: 10px 10px 0 0;
        }
        .header img {
            max-width: 160px;
            height: auto;
            margin-bottom: 10px;
        }
        .content {
            padding: 25px;
            background-color: white;
            border-radius: 0 0 10px 10px;
        }
        .greeting {
            margin-bottom: 20px;
            font-size: 16px;
            font-weight: 500;
        }
        .field {
            margin-bottom: 20px;
        }
        .field-label {
            font-weight: bold;
            color: #444;
            display: flex;
            align-items: center;
        }
        .field-label::before {
            content: \'📷\';
            margin-right: 8px;
            font-size: 16px;
        }
        .field-value {
            margin: 5px 0 0 24px;
            color: #555;
        }
        .action-button {
            display: inline-block;
            padding: 12px 24px;
            margin-top: 20px;
            background-color: #e6b800;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            box-shadow: 0 2px 4px rgba(0,0,0,0.2);
            transition: background-color 0.3s ease, transform 0.2s ease;
        }
        .action-button:hover {
            background-color: #cc9900;
            transform: translateY(-2px);
        }
        .footer {
            text-align: center;
            margin-top: 25px;
            font-size: 12px;
            color: #777;
        }
        .footer a {
            color: #e6b800;
            text-decoration: none;
        }
        .footer a:hover {
            text-decoration: underline;
        }
        .social-media a {
            display: inline-block;
            margin: 0 8px;
            width: 32px;
            height: 32px;
            background-color: #333333;
            border-radius: 50%;
            text-align: center;
            line-height: 32px;
            transition: background-color 0.3s ease;
        }
        .social-media img {
            width: 20px;
            height: 20px;
            vertical-align: middle;
        }
        .social-media a:hover {
            background-color: #e6b800;
        }
        @media screen and (max-width: 600px) {
            .container {
                margin: 10px;
                padding: 15px;
            }
            .header {
                padding: 15px;
            }
            .header img {
                max-width: 120px;
            }
            .content {
                padding: 15px;
            }
            .action-button {
                padding: 10px 20px;
                font-size: 14px;
            }
            .social-media a {
                width: 28px;
                height: 28px;
                line-height: 28px;
            }
            .social-media img {
                width: 18px;
                height: 18px;
            }
        }
    </style>
</head>
<body>
    <div class=\"container\">
        <div class=\"header\">
            <img src=\"{{logoUrl}}\" alt=\"Artiles Photography Studio\">
            <h2>{{subject}}</h2>
        </div>
        <div class=\"content\">
            <p class=\"greeting\">Estimado/a Cliente,</p>
            <p>Gracias por su interés en Artiles Photography Studio. A continuación, los detalles de su mensaje personalizado:</p>
            <div class=\"field\">
                <span class=\"field-label\">Fecha:</span>
                <p class=\"field-value\">{{date}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">Mensaje:</span>
                <p class=\"field-value\">{{body}}</p>
            </div>
            <a href=\"https://artilesphotography.com/contact\" class=\"action-button\">Contáctenos</a>
        </div>
        <div class=\"footer\">
            <p>Artiles Photography Studio</p>
            <p><a href=\"https://artilesphotography.com\">artilesphotography.com</a></p>
            <div class=\"social-media\">
                {{socialMediaLinks}}
            </div>
        </div>
    </div>
</body>
</html>', 'Plantilla para correos personalizados', 'CUSTOM_EMAIL', 'CUSTOM_EMAIL', '2025-06-04 22:54:14.530885'),
(4, '2025-06-04 22:54:14.530885', '<!DOCTYPE html>
<html>
<head>
    <meta charset=\"UTF-8\">
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">
    <style>
        body {
            font-family: \'Helvetica Neue\', \'Arial\', \'Verdana\', sans-serif;
            color: #333;
            line-height: 1.6;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .container {
            max-width: 600px;
            margin: 20px auto;
            padding: 20px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            background-color: #f9f9f9;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .header {
            background-color: #333333;
            color: white;
            padding: 20px;
            text-align: center;
            border-radius: 10px 10px 0 0;
        }
        .header img {
            max-width: 160px;
            height: auto;
            margin-bottom: 10px;
        }
        .content {
            padding: 25px;
            background-color: white;
            border-radius: 0 0 10px 10px;
        }
        .greeting {
            margin-bottom: 20px;
            font-size: 16px;
            font-weight: 500;
        }
        .field {
            margin-bottom: 20px;
        }
        .field-label {
            font-weight: bold;
            color: #444;
            display: flex;
            align-items: center;
        }
        .field-label::before {
            content: \'📷\';
            margin-right: 8px;
            font-size: 16px;
        }
        .field-value {
            margin: 5px 0 0 24px;
            color: #555;
        }
        .action-button {
            display: inline-block;
            padding: 12px 24px;
            margin-top: 20px;
            background-color: #e6b800;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            box-shadow: 0 2px 4px rgba(0,0,0,0.2);
            transition: background-color 0.3s ease, transform 0.2s ease;
        }
        .action-button:hover {
            background-color: #cc9900;
            transform: translateY(-2px);
        }
        .footer {
            text-align: center;
            margin-top: 25px;
            font-size: 12px;
            color: #777;
        }
        .footer a {
            color: #e6b800;
            text-decoration: none;
        }
        .footer a:hover {
            text-decoration: underline;
        }
        .social-media a {
            display: inline-block;
            margin: 0 8px;
            width: 32px;
            height: 32px;
            background-color: #333333;
            border-radius: 50%;
            text-align: center;
            line-height: 32px;
            transition: background-color 0.3s ease;
        }
        .social-media img {
            width: 20px;
            height: 20px;
            vertical-align: middle;
        }
        .social-media a:hover {
            background-color: #e6b800;
        }
        @media screen and (max-width: 600px) {
            .container {
                margin: 10px;
                padding: 15px;
            }
            .header {
                padding: 15px;
            }
            .header img {
                max-width: 120px;
            }
            .content {
                padding: 15px;
            }
            .action-button {
                padding: 10px 20px;
                font-size: 14px;
            }
            .social-media a {
                width: 28px;
                height: 28px;
                line-height: 28px;
            }
            .social-media img {
                width: 18px;
                height: 18px;
            }
        }
    </style>
</head>
<body>
    <div class=\"container\">
        <div class=\"header\">
            <img src=\"{{logoUrl}}\" alt=\"Artiles Photography Studio\">
            <h2>Recordatorio de Cita</h2>
        </div>
        <div class=\"content\">
            <p class=\"greeting\">Estimado/a {{clientName}},</p>
            <p>Este es un recordatorio de su cita con Artiles Photography Studio.</p>
            <div class=\"field\">
                <span class=\"field-label\">Título:</span>
                <p class=\"field-value\">{{title}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">Fecha y Hora:</span>
                <p class=\"field-value\">{{startTime}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">Ubicación:</span>
                <p class=\"field-value\">{{location}}</p>
            </div>
            <div class=\"field\">
                <span class=\"field-label\">Descripción:</span>
                <p class=\"field-value\">{{description}}</p>
            </div>
            <a href=\"https://artilesphotography.com/contact\" class=\"action-button\">Contáctenos</a>
        </div>
        <div class=\"footer\">
            <p>Artiles Photography Studio</p>
            <p><a href=\"https://artilesphotography.com\">artilesphotography.com</a></p>
            <div class=\"social-media\">
                {{socialMediaLinks}}
            </div>
        </div>
    </div>
</body>
</html>', 'Recordatorio de citas para contactos', 'APPOINTMENT_REMINDER', 'APPOINTMENT_REMINDER', '2025-06-04 22:54:14.530885');