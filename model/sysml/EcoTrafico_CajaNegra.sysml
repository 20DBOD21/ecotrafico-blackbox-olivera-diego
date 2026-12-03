package Starter_EcoTrafico_MagicGrid_CajaNegra_v2{

    doc /* Modelo de Caja Negra - Capa Problema MagicGrid (B1-B4).
           El SoI se representa como una unidad; no se modela arquitectura interna. */

    // Sistema de Interés (SoI)
    part def PlataformaEcoTrafico;
    part ecoTrafico : PlataformaEcoTrafico;

    // Actores y entidades externas
    part def GerenciaMovilidadAmbiente;
    part def OperadorCentroControl;
    part def AnalistaMovilidadAmbiente;
    part def CiudadanoConductor;
    part def PersonalOperacionMantenimiento;
    part def AdministradorSistema;
    part def InfraestructuraConectividad;
    part def EntornoVialAtmosferico;
    part def ServicioAnaliticaFutura;

    // B2 - Casos de uso
    use case def UC01_ConsultarCondicionesIntegradas {
        subject sistema : PlataformaEcoTrafico;
        actor analista : AnalistaMovilidadAmbiente;
        actor operador : OperadorCentroControl;
        objective {
            doc /* Consultar condiciones ambientales y de flujo vehicular
                   integradas por intersección/zona y periodo. */
        }
    }

    use case def UC02_GestionarAlertaUmbralAmbiental {
        subject sistema : PlataformaEcoTrafico;
        actor operador : OperadorCentroControl;
        objective {
            doc /* Recibir y consultar una alerta local cuando una medición
                   válida supera un umbral ambiental definido. */
        }
    }

    use case def UC03_ConsultarHistoricosTendencias {
        subject sistema : PlataformaEcoTrafico;
        actor analista : AnalistaMovilidadAmbiente;
        objective {
            doc /* Consultar registros históricos para analizar tendencias
                   y comparar condiciones entre periodos y zonas. */
        }
    }

    use case def UC04_ConsultarInformacionPublica {
        subject sistema : PlataformaEcoTrafico;
        actor ciudadano : CiudadanoConductor;
        objective {
            doc /* Consultar información pública, comprensible y pertinente
                   sobre condiciones ambientales y de tránsito. */
        }
    }

    use case def UC05_GestionarContinuidadSincronizacion {
        subject sistema : PlataformaEcoTrafico;
        actor tecnico : PersonalOperacionMantenimiento;
        actor conectividad : InfraestructuraConectividad;
        objective {
            doc /* Verificar conservación temporal de datos ante pérdida
                   de conectividad y sincronización al restablecerla. */
        }
    }

    use case def UC06_RevisarCalidadEstadoInformacion {
        subject sistema : PlataformaEcoTrafico;
        actor administrador : AdministradorSistema;
        objective {
            doc /* Revisar el estado y calidad de la información para
                   identificar registros válidos, incompletos, inválidos,
                   atrasados o no disponibles. */
        }
    }

    use case def UC07_ConsultarIndicadoresGestion {
        subject sistema : PlataformaEcoTrafico;
        actor gerencia : GerenciaMovilidadAmbiente;
        objective {
            doc /* Consultar indicadores agregados para apoyar decisiones
                   de movilidad y gestión ambiental. */
        }
    }

    use case def UC08_GestionarCondicionCritica {
        subject sistema : PlataformaEcoTrafico;
        actor operador : OperadorCentroControl;
        actor gerencia : GerenciaMovilidadAmbiente;
        objective {
            doc /* Identificar y consultar una condición crítica por
                   congestión alta y criterio ambiental aplicable;
                   el criterio de mala calidad del aire está pendiente. */
        }
    }

    // B3 - Contexto de Caja Negra
    // El SoI es la unidad central. Las entidades externas interactúan por la frontera.
    // La semántica detallada de flujos se documenta en data/03_flujos_contexto_B3.csv.
    part contextoCajaNegra {
        part soi : PlataformaEcoTrafico;
        part entorno : EntornoVialAtmosferico;
        part gerencia : GerenciaMovilidadAmbiente;
        part operador : OperadorCentroControl;
        part analista : AnalistaMovilidadAmbiente;
        part ciudadano : CiudadanoConductor;
        part tecnico : PersonalOperacionMantenimiento;
        part administrador : AdministradorSistema;
        part conectividad : InfraestructuraConectividad;
        part analiticaFutura : ServicioAnaliticaFutura;
    }
}
