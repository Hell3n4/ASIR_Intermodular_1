<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="es">
            <head>
                <meta charset="UTF-8"/>
                <title>Control Panel | OceanSafe Canary</title>
                <link rel="icon" type="../img" href="../img/favicon.png"/>
                <link rel="stylesheet" href="../css/bootstrap.css"/>
                <link rel="stylesheet" href="../css/style.css"/>
                <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css"/>
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;700&amp;display=swap" rel="stylesheet"/>
                <script src="../js/bootstrap.bundle.js" defer="defer"> </script>
                <script src="../js/main.js" defer="defer"> </script>
            </head>
            <body>
                <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top shadow">
                    <div class="container">
                        <a class="navbar-brand d-flex align-items-center" href="#">
                            <span class="fw-bold">OCEAN</span>
                            <span class="text-info fw-light">SAFE</span>
                        </a>
                        <div class="navbar-nav ms-auto">
                            <a class="nav-link" href="#dashboard">Dashboard</a>
                            <a class="nav-link" href="#zonas">Zonas</a>
                            <a class="nav-link" href="#personal">Equipo</a>
                            <a class="nav-link" href="#incidencias">Reportar</a>
                        </div>
                    </div>
                </nav>

                <div class="hero-section text-white d-flex align-items-center">
                    <div class="container text-center">
                        <h1 class="display-2 fw-bold">Monitorización Ambiental</h1>
                        <p class="lead">Puerto de la Cruz, Islas Canarias</p>
                        <div class="badge bg-info p-2 mt-2">Sistemas de Ciberseguridad Activos</div>
                    </div>
                </div>

                <div class="container my-5">

                    <div class="grid text-center gap-3 mb-5" id="dashboard">
                        <div class="g-col-12 g-col-md-3">
                            <div class="card shadow-sm border-0 bg-primary text-white p-3 h-100">
                                <h3 class="display-6 fw-bold"><xsl:value-of select="count(//sensor)"/></h3>
                                <p class="mb-0 small fw-bold">Sensores Totales</p>
                            </div>
                        </div>
                        <div class="g-col-12 g-col-md-3">
                            <div class="card shadow-sm border-0 bg-danger text-white p-3 h-100">
                                <h3 class="display-6 fw-bold"><xsl:value-of select="count(//sensor[@estado='alerta'])"/></h3>
                                <p class="mb-0 small fw-bold">Alertas Críticas</p>
                            </div>
                        </div>
                        <div class="g-col-12 g-col-md-3">
                            <div class="card shadow-sm border-0 bg-warning text-white p-3 h-100">
                                <h3 class="display-6 fw-bold"><xsl:value-of select="count(//sensor[@estado='mantenimiento'])"/></h3>
                                <p class="mb-0 small fw-bold">En Mantenimiento</p>
                            </div>
                        </div>
                        <div class="g-col-12 g-col-md-3">
                            <div class="card shadow-sm border-0 bg-success text-white p-3 h-100">
                                <h3 class="display-6 fw-bold"><xsl:value-of select="count(//sensor[@estado='activo'])"/></h3>
                                <p class="mb-0 small fw-bold">Sistemas Estables</p>
                            </div>
                        </div>
                    </div>

                    <h2 class="mb-4 section-title" id="zonas">Infraestructura por Zonas</h2>
                    <xsl:for-each select="ocean_safe/zonas/zona">
                        <div class="card mb-4 shadow-sm">
                            <div class="card-header bg-light">
                                <h3 class="h5 mb-0"><xsl:value-of select="nombre_zona"/></h3>
                            </div>
                            <div class="card-body p-0">
                                <table class="table table-hover mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th>ID</th>
                                            <th>Modelo</th>
                                            <th>Estado</th>
                                            <th>Responsable</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <xsl:for-each select="dispositivos/sensor">
                                            <tr>
                                                <xsl:if test="@estado='alerta'">
                                                    <xsl:attribute name="class">table-danger align-middle</xsl:attribute>
                                                </xsl:if>
                                                <td class="fw-bold"><xsl:value-of select="@id_dispositivo"/></td>
                                                <td><xsl:value-of select="modelo"/></td>
                                                <td><xsl:value-of select="@estado"/></td>
                                                <td><xsl:value-of select="@responsable"/></td>
                                            </tr>
                                        </xsl:for-each>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </xsl:for-each>

                    <h2 class="mt-5 mb-4 section-title" id="personal">Equipo Responsable</h2>
                    <div class="row mb-5">
                        <xsl:for-each select="ocean_safe/personal/tecnico">
                            <div class="col-md-6 mb-3">
                                <div class="card border-start border-info border-4 shadow-sm h-100">
                                    <div class="card-body">
                                        <h5 class="card-title text-primary"><xsl:value-of select="nombre"/></h5>
                                        <p class="card-text text-muted"><xsl:value-of select="especialidad"/></p>
                                        <small class="text-uppercase fw-bold text-secondary">ID: <xsl:value-of select="@id_emp"/></small>
                                    </div>
                                </div>
                            </div>
                        </xsl:for-each>
                    </div>

                    <hr class="my-5" />
                    <div class="row justify-content-center" id="incidencias">
                        <div class="col-lg-8">
                            <div class="card shadow border-0 p-4">
                                <h2 class="mb-3">Datos de control de boyas</h2>
                                <p class="text-muted">Rellena este formulario para indicar incidencias</p>

                                <form id="formPractica" method="post" action="#" class="needs-validation" novalidate="novalidate">
                                    <div class="form-floating mt-3">
                                        <input type="text" class="form-control" name="id_tecnico" id="id_tecnico" placeholder="ID Técnico" required="required" />
                                        <label for="id_tecnico">Responsable (ID Técnico)</label>
                                    </div>
                                    <small class="form-text text-muted ms-1">Introduce tu ID de Técnico. <strong>Ej: TEC-01</strong></small>
                                    <div class="form-floating mt-3">
                                        <input type="password" class="form-control" name="password" id="password" placeholder="Contraseña" required="required" />
                                        <label for="password">Contraseña</label>
                                    </div>
                                    <small class="form-text text-muted ms-1">Introduce tu ID de Contraseña </small>
                                    <div class="form-floating mt-3">
                                        <input type="text" class="form-control" name="ID_Boya" id="ID_Boya" placeholder="ID Boya" required="required" />
                                        <label for="ID_Boya">ID del equipo</label>
                                    </div>
                                    <small class="form-text text-muted ms-1">Introduce tu ID del equipo. <strong>Ej: SN-001</strong></small>
                                    <div class="form-floating mt-3">
                                        <input type="text" class="form-control" name="Modelo" id="Modelo" placeholder="Modelo" required="required" />
                                        <label for="Modelo">Modelo del equipo</label>
                                    </div>
                                    <small class="form-text text-muted ms-1">Introduce el modelo del equipo. <strong>Ej: AquaGuard v2.0</strong></small>
                                    <div class="form-floating mt-3">
                                        <textarea class="form-control" placeholder="Comentarios" id="comments" style="height: 100px"></textarea>
                                        <label for="comments">Comentarios e Incidencias</label>
                                    </div>

                                    <div class="mt-3">
                                        <label class="form-label d-block fw-bold">Estado:</label>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="estado" id="est_alerta" value="alerta" required="required" />
                                            <label class="form-check-label" for="est_alerta">Alerta</label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="estado" id="est_activo" value="activo" />
                                            <label class="form-check-label" for="est_activo">Activo</label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="estado" id="est_mantenimiento" value="mantenimiento" />
                                            <label class="form-check-label" for="est_mantenimiento">Mantenimiento</label>
                                        </div>
                                    </div>

                                    <div class="form-check mb-4">
                                        <input class="form-check-input" type="checkbox" id="terms" required="required" />
                                        <label class="form-check-label" for="terms">Confirmo que los datos técnicos son correctos según el protocolo OceanSafe.</label>
                                    </div>

                                    <button type="submit" class="btn btn-primary w-100 py-2">Enviar Datos</button>
                                </form>
                            </div>
                        </div>
                    </div>

                </div> <footer class="bg-dark text-white text-center py-4 mt-5">
                    <p class="mb-0">© 2026 OceanSafe Canary Solutions</p>
                </footer>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>