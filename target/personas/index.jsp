<%@ page import="org.uv.dao.*, org.uv.model.*, java.util.*" %>
<%
    PersonaDAO dao = new PersonaDAOImpl();

    String method = request.getMethod();
    if ("POST".equalsIgnoreCase(method)) {
        String accion = request.getParameter("accion");

        if ("agregar".equals(accion)) {
            dao.agregar(new Persona(0,
                request.getParameter("nombre"),
                request.getParameter("direccion"),
                request.getParameter("telefono")));
        } else if ("modificar".equals(accion)) {
            dao.modificar(new Persona(
                Integer.parseInt(request.getParameter("clave")),
                request.getParameter("nombre"),
                request.getParameter("direccion"),
                request.getParameter("telefono")));
        } else if ("eliminar".equals(accion)) {
            dao.eliminar(Integer.parseInt(request.getParameter("clave")));
        }
        response.sendRedirect("index.jsp");
        return;
    }

    List<Persona> lista = dao.listar();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>CRUD Personas JSP + DAO</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4">
    <h1 class="text-center mb-4">CRUD Personas</h1>

    <!-- Formulario de alta -->
    <form method="post" class="row g-2 mb-4">
        <input type="hidden" name="accion" value="agregar">
        <div class="col-md-3">
            <input type="text" class="form-control" name="nombre" placeholder="Nombre" required>
        </div>
        <div class="col-md-3">
            <input type="text" class="form-control" name="direccion" placeholder="Dirección" required>
        </div>
        <div class="col-md-3">
            <input type="text" class="form-control" name="telefono" placeholder="Teléfono" required>
        </div>
        <div class="col-md-3">
            <button type="submit" class="btn btn-primary w-100">Agregar</button>
        </div>
    </form>

    <!-- Listado -->
    <% if (lista != null && !lista.isEmpty()) { %>
        <table class="table table-bordered table-striped text-center align-middle">
            <thead class="table-dark">
                <tr>
                    <th>Clave</th>
                    <th>Nombre</th>
                    <th>Dirección</th>
                    <th>Teléfono</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
            <% for (Persona p : lista) { %>
                <tr>
                    <td><%= p.getClave() %></td>
                    <td><%= p.getNombre() %></td>
                    <td><%= p.getDireccion() %></td>
                    <td><%= p.getTelefono() %></td>
                    <td>
                        <form method="post" class="d-inline">
                            <input type="hidden" name="accion" value="modificar">
                            <input type="hidden" name="clave" value="<%= p.getClave() %>">
                            <div class="input-group input-group-sm">
                                <input type="text" name="nombre" value="<%= p.getNombre() %>" class="form-control" required>
                                <input type="text" name="direccion" value="<%= p.getDireccion() %>" class="form-control" required>
                                <input type="text" name="telefono" value="<%= p.getTelefono() %>" class="form-control" required>
                                <button type="submit" class="btn btn-warning">Actualizar</button>
                            </div>
                        </form>
                        <form method="post" class="d-inline" onsubmit="return confirm('¿Seguro que quieres eliminar esta persona?')">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="clave" value="<%= p.getClave() %>">
                            <button type="submit" class="btn btn-danger btn-sm mt-1">Eliminar</button>
                        </form>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    <% } else { %>
        <div class="alert alert-info text-center">No hay registros.</div>
    <% } %>
</div>
</body>
</html>
