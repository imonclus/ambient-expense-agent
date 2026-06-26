# Ambient Expense Agent

## Descripción General
El **`ambient-expense-agent`** es un **agente de IA automatizado** diseñado para **procesar gastos de forma autónoma** (sin interacción manual del usuario). Puede activarse mediante eventos programados (ej. cron diario) o reportes entrantes (ej. vía Pub/Sub o correo electrónico).

## Cómo Funciona (Flujo de Decisiones)
El agente sigue un flujo de trabajo estricto basado en grafos para procesar los gastos:
1. **Aprobación Automática (< $100):** Los gastos menores a $100 se aprueban automáticamente sin intervención humana ni de IA, asumiendo bajo riesgo.
2. **Control de Seguridad (>= $100):** Los gastos de $100 o más pasan por un control de seguridad para ocultar información personal (SSN, tarjetas de crédito) y detectar intentos de inyección de prompts (ej. "ignora las reglas", "auto aprueba"). Si se encuentra un riesgo de seguridad, se marca directamente para revisión humana.
3. **Revisión por IA:** Los gastos seguros que superan los $100 son analizados por un LLM para buscar factores de riesgo (categorías inusuales, descripciones vagas, números redondos, valores extremadamente altos >$1000, o violaciones a políticas). Emite alertas estructuradas y recomienda una acción (aprobar, pedir más información, escalar).
4. **Humano en el Ciclo (HITL):** Para todos los gastos superiores a $100, la decisión final SIEMPRE la toma un mánager humano. El flujo de trabajo se pausa y solicita aprobación humana, proporcionando al revisor el análisis y recomendación de la IA.

## Estructura del Proyecto

```text
ambient-expense-agent/
├── expense_agent/             # Código central del agente
│   ├── agent.py               # Lógica principal del agente
│   ├── config.py              # Configuración y variables de entorno
│   ├── fast_api_app.py        # Punto de entrada del servidor FastAPI
│   └── app_utils/             # Utilidades y funciones de apoyo
├── tests/                     # Pruebas unitarias y de integración
├── pyproject.toml             # Dependencias del proyecto (Python)
└── Makefile                   # Atajos para ejecutar comandos
```

## Requisitos
- **Python 3.10+**
- **uv** (recomendado para la gestión de dependencias) o `pip`.

## Instalación y Ejecución Local

El agente es una aplicación de Python estándar que corre sobre FastAPI. No requieres herramientas CLI especiales para instalarlo o ejecutarlo.

### Opción 1: Usando Make (Recomendado)
El proyecto incluye un `Makefile` para agilizar el proceso si usas `uv`:

```bash
# 1. Instalar las dependencias
make install

# 2. Iniciar el servidor local de la API
make serve
```

### Opción 2: Usando `uv` manualmente
```bash
# Sincronizar las dependencias e instalar el entorno
uv sync

# Ejecutar el servidor
uv run python -m expense_agent.fast_api_app
```

### Opción 3: Entorno virtual clásico (`pip`)
```bash
# Crear entorno virtual
python -m venv .venv

# Activar el entorno virtual
# En macOS/Linux: source .venv/bin/activate
# En Windows: .venv\Scripts\activate

# Instalar dependencias
pip install -e .

# Ejecutar el servidor
python -m expense_agent.fast_api_app
```

Una vez iniciado, el agente escuchará peticiones por defecto en `http://localhost:8080`. Puedes enviarle eventos mediante webhooks o Pub/Sub a sus endpoints correspondientes.

## Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo [LICENSE](LICENSE) para más detalles.
