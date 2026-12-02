<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Informe Sprint 1 — Grupo 08</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      margin: 0;
      background-color: #f4f6f8;
      color: #24292f;
      line-height: 1.6;
    }
    header {
      background: linear-gradient(135deg, #243b55, #6b3e4b);
      color: white;
      padding: 40px 20px;
      text-align: center;
    }
    header h1 { margin: 0 0 10px 0; font-size: 28px; }
    header p { margin: 5px 0; opacity: 0.9; }
    .btn-volver {
      display: inline-block;
      margin-top: 15px;
      padding: 10px 18px;
      background-color: #3b6e8c;
      color: white;
      text-decoration: none;
      border-radius: 6px;
      font-weight: bold;
    }
    .btn-volver:hover { background-color: #2c546c; }
    main {
      max-width: 960px;
      margin: 30px auto;
      padding: 0 20px;
    }
    .tarjeta {
      background: white;
      border: 1px solid #d0d7de;
      border-radius: 8px;
      padding: 25px;
      margin-bottom: 25px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.04);
    }
    h2 {
      color: #1f4e78;
      border-bottom: 2px solid #eaeef2;
      padding-bottom: 8px;
      margin-top: 0;
    }
    h3 { color: #2c546c; margin-top: 22px; }
    table {
      width: 100%;
      border-collapse: collapse;
      margin: 15px 0;
    }
    th, td {
      border: 1px solid #d0d7de;
      padding: 10px;
      text-align: left;
    }
    th { background-color: #f6f8fa; }
    .evidencia {
      margin: 18px 0;
      text-align: center;
      background: #f6f8fa;
      padding: 15px;
      border-radius: 6px;
      border: 1px solid #d0d7de;
    }
    .evidencia img {
      max-width: 100%;
      height: auto;
      border-radius: 4px;
      border: 1px solid #ccc;
    }
    .evidencia p {
      margin: 10px 0 0 0;
      font-size: 14px;
      color: #57606a;
      font-weight: bold;
    }
  </style>
</head>
<body>

  <header>
    <h1>Informe Técnico — Sprint 1: Montaje de Infraestructura</h1>
    <p>Proyecto Final · Sistemas Operativos · Grupo 08</p>
    <p>Integrantes: Jesús David Ramírez, Luis Fernando Dagua y Miguel Ángel Perdomo</p>
    <a href="./index.html" class="btn-volver">← Volver al inicio</a>
  </header>

  <main>
    <section class="tarjeta">
      <h2>1. Resumen de Máquinas Virtuales</h2>
      <p>En este primer sprint se realizó la creación, particionado manual, configuración de red e instantáneas base de dos entornos Linux sobre VirtualBox:</p>
      <table>
        <thead>
          <tr>
            <th>Parámetro</th>
            <th>Máquina Gráfica (<code>g08-grafica</code>)</th>
            <th>Máquina Consola (<code>g08-consola</code>)</th>
          </tr>
        </thead>
        <tbody>
          <tr>
            <td><strong>Sistema Operativo</strong></td>
            <td>Pop!_OS 24.04 LTS</td>
            <td>AlmaLinux (Modo CLI / Sin interfaz gráfica)</td>
          </tr>
          <tr>
            <td><strong>Disco Virtual</strong></td>
            <td>20 GB (VDI)</td>
            <td>20 GB (VDI)</td>
          </tr>
          <tr>
            <td><strong>Memoria RAM / CPU</strong></td>
            <td>4910 MB RAM / 4 CPUs</td>
            <td>Configuración base consola</td>
          </tr>
          <tr>
            <td><strong>Adaptadores de Red</strong></td>
            <td>Adaptador 1: NAT · Adaptador 2: Solo-anfitrión</td>
            <td>Adaptador 1: NAT · Adaptador 2: Solo-anfitrión</td>
          </tr>
        </tbody>
      </table>
    </section>

    <section class="tarjeta">
      <h2>2. Particionado Manual y Verificación de Disco</h2>
      <p>Se estructuró el almacenamiento definiendo particiones independientes para arranque (<code>/boot</code>), sistema raíz (<code>/</code>) y área de intercambio (<code>SWAP</code>), verificadas mediante los comandos <code>lsblk</code> y <code>df -h</code>.</p>

      <div class="evidencia">
        <img src="./evidencias/sprint1/ParticionesGrafica.png" alt="Particiones en g08-grafica">
        <p>Figura 1: Verificación de particiones y espacio en disco (lsblk y df -h) en Pop!_OS (g08-grafica).</p>
      </div>

      <div class="evidencia">
        <img src="./evidencias/sprint1/ParticionesConsola-ip%20br%20a.png" alt="Particiones e interfaces en g08-consola">
        <p>Figura 2: Verificación de almacenamiento e interfaces de red en AlmaLinux (g08-consola).</p>
      </div>
    </section>

    <section class="tarjeta">
      <h2>3. Configuración de Red (NAT + Solo-Anfitrión) y SSH</h2>
      <p>Se habilitaron dos tarjetas de red en VirtualBox para permitir salida a internet mediante NAT y comunicación interna aislada entre las máquinas virtuales y el equipo anfitrión mediante red Solo-Anfitrión y servicio SSH.</p>

      <h3>Configuración en Entorno Gráfico (g08-grafica)</h3>
      <div class="evidencia">
        <img src="./evidencias/sprint1/red1Grafica.png" alt="Adaptador 1 NAT en g08-grafica">
        <p>Figura 3: Configuración Adaptador 1 (NAT) en g08-grafica.</p>
      </div>
      <div class="evidencia">
        <img src="./evidencias/sprint1/red2Grafica.png" alt="Adaptador 2 Solo-anfitrión en g08-grafica">
        <p>Figura 4: Configuración Adaptador 2 (Red Solo-Anfitrión) en g08-grafica.</p>
      </div>

      <h3>Configuración en Entorno Consola (g08-consola)</h3>
      <div class="evidencia">
        <img src="./evidencias/sprint1/red1Consola.png" alt="Adaptador 1 NAT en g08-consola">
        <p>Figura 5: Configuración Adaptador 1 (NAT) en g08-consola.</p>
      </div>
      <div class="evidencia">
        <img src="./evidencias/sprint1/red2Consola.png" alt="Adaptador 2 Solo-anfitrión en g08-consola">
        <p>Figura 6: Configuración Adaptador 2 (Red Solo-Anfitrión) en g08-consola.</p>
      </div>

      <h3>Prueba de Conectividad Interna y Acceso Remoto SSH</h3>
      <div class="evidencia">
        <img src="./evidencias/sprint1/RedinternaSSH.png" alt="Prueba de conexión SSH y red interna">
        <p>Figura 7: Verificación de comunicación por red interna y acceso mediante protocolo SSH.</p>
      </div>
    </section>

    <section class="tarjeta">
      <h2>4. Instantáneas de Respaldo (<code>instalacion-limpia</code>)</h2>
      <p>Una vez completadas las instalaciones base, actualizaciones y pruebas de red, se generó una instantánea denominada <code>instalacion-limpia</code> en ambas máquinas virtuales para garantizar un punto de restauración estable antes de los siguientes sprints.</p>

      <div class="evidencia">
        <img src="./evidencias/sprint1/instantaneaGrafica.png" alt="Instantánea g08-grafica">
        <p>Figura 8: Instantánea instalacion-limpia creada en g08-grafica.</p>
      </div>

      <div class="evidencia">
        <img src="./evidencias/sprint1/instantaneaConsola.png" alt="Instantánea g08-consola">
        <p>Figura 9: Instantánea instalacion-limpia creada en g08-consola.</p>
      </div>
    </section>
  </main>

</body>
</html>
