# API de pedidos con MuleSoft

Proyecto que hice para practicar MuleSoft. Es una API REST que maneja clientes y pedidos guardados en PostgreSQL. Los pedidos se pueden crear y consultar en JSON o en XML, y la conversión entre los dos la hace DataWeave.

## Con qué está hecho

Mule 4 y Anypoint Studio, RAML + APIkit (los flujos salen del contrato), DataWeave, PostgreSQL en Docker y Postman para probar.

## Qué se puede hacer

| Método | Ruta | Para qué |
|---|---|---|
| GET | `/api/clientes` | Ver los clientes |
| GET | `/api/clientes/{id}` | Ver un cliente |
| POST | `/api/clientes` | Crear un cliente |
| GET | `/api/pedidos?estado=PAGADO` | Ver pedidos (el filtro es opcional) |
| GET | `/api/pedidos/{id}` | Ver un pedido con sus items |
| POST | `/api/pedidos` | Crear un pedido en JSON o XML |

Si se manda `Accept: application/xml`, los pedidos responden en XML.

## Cómo correrlo

1. Levantar la base de datos (ya trae tablas y datos de ejemplo):

   ```
   cd docker
   docker compose up -d
   ```

2. Importar el proyecto en Anypoint Studio y darle `Run As > Mule Application`.
3. Probar en `http://localhost:8081/console/` o con la colección de Postman que está en `postman/`.

Ejemplo de un pedido en XML:

```
curl -X POST http://localhost:8081/api/pedidos \
  -H "Content-Type: application/xml" -H "Accept: application/xml" \
  -d "<pedido><clienteId>3</clienteId><items><item><producto>Silla</producto><cantidad>1</cantidad><precioUnitario>450000</precioUnitario></item></items></pedido>"
```

Las claves de la base de datos son solo para correrlo en local.

## Cosas que aprendí haciéndolo

- Que el JSON y el XML lleguen al mismo modelo interno, para no repetir la lógica de crear el pedido.
- Guardar el pedido y sus items en una transacción, para que no quede un pedido a medias si algo falla.
- Agrupar con DataWeave el resultado del JOIN (una fila por item) para devolver cada pedido con su lista de items.
- Devolver errores claros: 404 si no existe, 400 si los datos están mal, 409 si el email ya está, 503 si la base está caída.

La continuación de este proyecto, con colas, reintentos y Batch, está en [integracion-pedidos-mule](https://github.com/kokiutos/integracion-pedidos-mule).
