# Café Alegra · Propuesta de Rediseño Web y E-commerce

Propuesta estratégica y técnica de rediseño para la tostaduría artesanal **Café Alegra** (Rancagua, Chile), desarrollada por **Manuel** a partir de los requerimientos y acuerdos del documento directriz (*"Plano definitivo de la página web para analizar el jueves con Manuel"*).

El proyecto incluye la **maqueta interactiva completa (HTML5 / CSS3 / Vanilla JS)** y el **tema hijo oficial para WordPress y WooCommerce** (`cafe-alegra-child`), estructurado para **Hello Elementor**.

---

## 1. Arquitectura de Navegación: Las 4 Puertas Principales

Desde la página de inicio ([`index.html`](index.html)), el cliente accede directamente a los cuatro ejes comerciales sin fricción:

1. **Nuestra Tienda:** Puerta comercial minorista con arquitectura simplificada en 3 categorías estables.
2. **Café para tu Negocio:** Puerta B2B para cafeterías, restaurantes, empresas y oficinas, con formulario de cotización mayorista y asesoría en calibración de equipos.
3. **Seguimiento de Pedidos:** Enlace directo de rastreo mediante Blue Express con RUT y número de envío.
4. **Atención al Cliente:** Canal directo vía WhatsApp (+56 9 7794 2117) y formulario con tiempos de respuesta de 24 a 48 hrs hábiles.

> **Integración de Marca:** La historia institucional (*"Nuestra Casa de Cafés"*) se incorporó al flujo principal del Inicio, destacando el origen en Rancagua, la tostaduría artesanal y el rescate patrimonial campesino.

---

## 2. Catálogo Comercial: Tres Categorías Estables

Se eliminó la denominación *"Familias"* para establecer una jerarquía de tienda limpia y duradera:

### A. Café de Especialidad ([`cafe-de-especialidad.html`](cafe-de-especialidad.html))
- **Cafés de Origen Único (84–85 SCA):** Lotes de altura (Guatemala, Bolivia, Colombia). Los orígenes, variedades y microlotes varían según la cosecha estacional sin alterar la estructura fija del menú.
- **Colección Praliné / Sabores de Autor:** Grano arábica fusionado artesanalmente con frutos secos tostados (Avellana Chilena, Nuez, Pistacho) y notas gourmet (Cardamomo).
- **Packs Variables:** Cajas de degustación y regalo con selecciones rotativas.

### B. Cafés de Nuestra Tradición ([`cafes-de-tradicion-chilena.html`](cafes-de-tradicion-chilena.html))
- **Café de Higos (Disponible):** Higos seleccionados cortados, deshidratados, tostados y molidos. 0% cafeína.
- **Café de Trigo (Estructura lista / En reserva):** Rescate patrimonial de la tradición campesina de la VI Región. Habilitado para preventa o reserva de cosecha.

### C. Complementos Cafeteros ([`complementos.html`](complementos.html))
- Accesorios indispensables para el ritual del café en casa: Prensas francesas (acabado cobrizo), Cafeteras italianas Moka (rojo clásico), teteras cuello de cisne y filtros reutilizables de acero inoxidable.

---

## 3. Paleta Oficial de Colores y Tokens de Marca

Integrados en las hojas de estilo web ([`assets/css/styles.css`](assets/css/styles.css)) y en el tema hijo de WordPress ([`wp-content/themes/cafe-alegra-child/assets/css/brand.css`](wp-content/themes/cafe-alegra-child/assets/css/brand.css)):

| Color | Código HEX | Aplicación en la Marca |
| :--- | :--- | :--- |
| **Cobrizo** | `#9B552B` | Color maestro de acento, Praliné Nuez y Caramelo, Botones principales |
| **Pistacho** | `#507B2E` | Praliné Pistacho & Amaretto, Categoría Complementos |
| **Avellana (Borgoña)** | `#9C182F` | Praliné Avellana Chilena, Categoría Tradición |
| **Cardamomo** | `#C0CA80` | Praliné Cardamomo Gourmet |
| **Café Huila** | `#443123` | Especialidad Huila / Antioquia |
| **Rojo Huila** | `#BF1818` | Acentos de microlotes colombianos |
| **Espresso Profundo** | `#1B120C` | Tipografía principal y fondos oscuros |
| **Crema Marfil** | `#FDFBF7` | Fondo principal cálido y tarjetas |

---

## 4. Innovaciones de UX y Fichas de Producto

- **Módulo "¿Quieres saber más?" Interactivo:**
  Ubicado en la ficha de producto ([`producto.html`](producto.html)), permanece **oculto por defecto** para mantener la compra ágil. Al pulsar el botón, despliega la historia del territorio, altitud, varietales, método de beneficio (lavado / secado) y notas de cata, acompañado de un botón claro para regresar a la tienda.
- **Selector de Presentación:** Radios táctiles accesibles para elegir entre *Grano entero* o *Molienda media* (orígenes) y *100 g* o *250 g* (Praliné), recalculando precios en tiempo real sin recargar página.
- **Tarjetas de Catálogo Boutique:** Grilla de 3 columnas (`grid g3`) compacta y balanceada (~300px de ancho × ~420px de alto), con la bolsa a escala natural sobre pedestal degradado suave.
- **Banner Principal (Hero) Armónico:** Altura equilibrada (`clamp(440px, 64vh, 580px)`) para permitir visibilidad inmediata de la barra de confianza y de las categorías comerciales al cargar la página.
- **Consentimiento de Cookies (GDPR / Chile):** Barra inferior fija con opciones *"Aceptar todas"* y *"Solo esenciales"*, persistencia en `localStorage` y botón de preferencias en el footer, 100% compatible con WordPress.
- **Política de Despacho:** Envíos a todo Chile vía **Blue Express**, calculados según región y comuna en el checkout. **No aplica despacho gratuito** (definición comercial del cliente).

---

## 5. Auditoría y Optimización SEO On-Page (Chile)

Implementada en los 38 archivos HTML del sitio:
- **Títulos y Meta Descripciones:** Redactados para captar intención de búsqueda transaccional en Google Chile (*"Café de especialidad en grano y molido Chile | Despacho Blue Express"*).
- **Open Graph y Twitter Cards:** Configurados con `og:locale: es_CL`, `og:site_name`, y tarjetas de imagen grande.
- **Datos Estructurados (Schema.org JSON-LD):**
  - `Store` / `Organization` en el Inicio con ubicación en Rancagua, horario y WhatsApp.
  - `CollectionPage` e `ItemList` en Tienda y Café de Especialidad.
  - `Product` con ofertas en CLP, disponibilidad e IVA incluido en las fichas de producto.
  - `Article` en las 5 notas educativas del blog barista.

---

## 6. Estado de Integración y Conexión con WordPress / WooCommerce

### Entornos activos
- **WordPress Staging (Tema Hijo en vivo):** `https://cafealegra.cl/myfreshinstall02/`
- **Panel WP-Admin Staging:** `https://cafealegra.cl/myfreshinstall02/wp-admin/`
- **Demo estática (GitHub Pages, rama `main`):** `https://manuel-gy.github.io/CafeAlegra-Propuesta/`
- **Tema hijo:** `cafe-alegra-child` (tema padre: `generatepress`), ubicado en [`wp-content/themes/cafe-alegra-child`](wp-content/themes/cafe-alegra-child) y empaquetado en [`cafe-alegra-child.zip`](cafe-alegra-child.zip).

### Despliegue automático hacia WordPress Staging (`deploy-wp.ps1`)
Para evitar exponer credenciales en GitHub o GitHub Pages, el acceso a WP-Admin se guarda **solo en el archivo local `.env.wp.local`** (ignorado por `.gitignore`) con el siguiente formato:

```env
WP_URL=https://cafealegra.cl/myfreshinstall02
WP_USER=<usuario_o_correo_wp_admin>
WP_PASS=<contrasena_wp_admin>
```

Con `.env.wp.local` presente, basta ejecutar desde la raíz del repositorio:

```powershell
pwsh -NoProfile -File .\deploy-wp.ps1
```

El script [`deploy-wp.ps1`](deploy-wp.ps1) realiza automáticamente:
1. Sincroniza los archivos `*.html` y `assets/` de la raíz hacia `wp-content/themes/cafe-alegra-child/`.
2. Incrementa la versión en `wp-content/themes/cafe-alegra-child/style.css` (para invalidar caché en WordPress).
3. Regenera [`cafe-alegra-child.zip`](cafe-alegra-child.zip) con rutas `/` compatibles con Linux/WordPress.
4. Inicia sesión en `wp-admin`, sube el `.zip`, confirma el reemplazo del tema hijo y verifica en vivo la versión publicada.

> **Opciones útiles:** `.\deploy-wp.ps1 -ZipOnly` (solo sincroniza y genera el `.zip` sin subir) o `.\deploy-wp.ps1 -SkipBump` (sube sin incrementar la versión).

### Contenido del tema hijo
El tema hijo [`wp-content/themes/cafe-alegra-child`](wp-content/themes/cafe-alegra-child) incluye:
- **`brand.css` y `styles.css`:** Variables CSS y estilos de la propuesta compatibles con el catálogo de WooCommerce.
- **`functions.php`:**
  - Soporte para WooCommerce y temas hijos (`generatepress`).
  - Enrutador 1:1 de las plantillas HTML en `pages/` e inyección dinámica de productos, precios y stock desde WooCommerce (`window.WC_PRODUCTS` / `window.WC_SOLDOUT`).
  - Cache-busting dinámico con `filemtime` y cabeceras `no-cache` para staging (LiteSpeed).
  - Hook `woocommerce_single_product_summary` para renderizar historia desde ACF y aviso de productos agotados con botón de WhatsApp.
  - Shortcodes listos para Elementor: `[cafe_alegra_subcat_nav]`, `[cafe_alegra_quality_pillars]`, `[cafe_alegra_praline_palette]`, `[cafe_alegra_casa_cafes]`.
- **`GUIA-ELEMENTOR-ESPECIALIDAD.md`:** Manual paso a paso para maquetar contenedores en Elementor Pro.

---

## 7. Lo que Falta para Pasar a Producción (Checklist de Manuel con su Cliente)

Puntos clave que Manuel debe coordinar y definir con Café Alegra antes del lanzamiento en producción:

### 1. Acceso al Entorno de Staging
- [x] Entorno de pruebas activo en `https://cafealegra.cl/myfreshinstall02/` con tema hijo `cafe-alegra-child` instalado y despliegue automatizado vía [`deploy-wp.ps1`](deploy-wp.ps1).
- [ ] Confirmar ventana de pase a producción en `https://cafealegra.cl/` (sin afectar la tienda activa durante pruebas).

### 2. Catálogo y Fotografía de Café de Higos
- [ ] Definir los gramajes finales de venta con el cliente (ej. 250 g / 500 g).
- [ ] Fijar los precios con IVA incluido.
- [ ] Recibir la fotografía oficial de la bolsa / packshot de Café de Higos para reemplazar la imagen temporal.

### 3. Definición Comercial de Café de Trigo
- [ ] Confirmar con Café Alegra la fecha estimada de cosecha para definir si se habilita el botón de *"Reserva de Cosecha / Pre-orden"* o si se mantiene temporalmente como ficha informativa de patrimonio.

### 4. Matriz de Tarifas Blue Express
- [ ] Cargar la tabla oficial de costos de despacho por región y comuna en WooCommerce Shipping (pagadas por el comprador en el checkout; no aplica despacho gratuito).

### 5. Pasarela de Pagos (Transbank Webpay Plus)
- [ ] Probar una transacción simulada con Webpay Plus en el staging de WooCommerce.

### 6. Campos Personalizados ACF en WooCommerce
- [ ] Crear el grupo de campos para productos con los slugs:
  - `alegra_historia_titulo` (Texto)
  - `alegra_historia_cuerpo` (Área de texto)
  - `alegra_historia_kicker` (Texto corto)

### 7. Reunión de Revisión Final
- [ ] Revisión visual y funcional de Manuel junto al cliente Café Alegra en móvil y escritorio antes de publicar en el dominio oficial.

---

## 8. Estructura de Archivos del Proyecto

```text
CafeAlegra-Propuesta/
├── index.html                           # Inicio con 4 puertas y "Nuestra Casa de Cafés"
├── tienda.html                          # Tienda general con 3 categorías y filtros
├── cafe-de-especialidad.html            # Catálogo de Especialidad (Orígenes + Praliné)
├── cafes-de-tradicion-chilena.html      # Cafés de Tradición (Higos y Trigo)
├── complementos.html                    # Accesorios y cafeteras para el ritual
├── cafe-para-tu-negocio.html            # Puerta B2B y cotizador mayorista
├── producto.html                        # Ficha de producto con selector y "¿Quieres saber más?"
├── cobertura.html                       # Zonas de despacho Blue Express y políticas
├── seguimiento.html                     # Rastreo de envíos
├── contacto.html                        # Formulario de atención y WhatsApp directo
├── nosotros.html                        # Historia y valores de la tostaduría
├── blog.html                            # Índice de cultura y ritual cafetero
├── articulo-*.html                      # 5 artículos educativos barista
├── assets/
│   ├── css/styles.css                   # Sistema de diseño, tokens de color y layout
│   ├── js/products.js                   # Base de datos local de productos y relatos
│   ├── js/main.js                       # Lógica de carrito, cookies, filtros y navegación
│   └── img/                             # Packshots transparentes y recursos gráficos
└── wp-content/themes/cafe-alegra-child/ # Tema hijo de WordPress
    ├── style.css                        # Cabecera del tema hijo
    ├── functions.php                    # Hooks ACF, WooCommerce, cookies y shortcodes
    ├── GUIA-ELEMENTOR-ESPECIALIDAD.md   # Guía paso a paso de armado en Elementor
    └── assets/css/brand.css             # Tokens CSS de marca para WordPress
```
