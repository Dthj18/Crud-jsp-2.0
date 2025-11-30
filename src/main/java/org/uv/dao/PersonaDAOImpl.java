package org.uv.dao;

import org.uv.model.Persona;
import org.uv.util.ConnectionFactory;

import java.sql.*;
import java.util.*;

public class PersonaDAOImpl implements PersonaDAO {

    @Override
    public void agregar(Persona persona) throws Exception {
        String sql = "INSERT INTO personas (nombre, direccion, telefono) VALUES (?, ?, ?)";
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, persona.getNombre());
            ps.setString(2, persona.getDireccion());
            ps.setString(3, persona.getTelefono());
            ps.executeUpdate();
        }
    }

    @Override
    public void modificar(Persona persona) throws Exception {
        String sql = "UPDATE personas SET nombre=?, direccion=?, telefono=? WHERE clave=?";
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, persona.getNombre());
            ps.setString(2, persona.getDireccion());
            ps.setString(3, persona.getTelefono());
            ps.setInt(4, persona.getClave());
            ps.executeUpdate();
        }
    }

    @Override
    public void eliminar(int clave) throws Exception {
        String sql = "DELETE FROM personas WHERE clave=?";
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, clave);
            ps.executeUpdate();
        }
    }

    @Override
    public List<Persona> listar() throws Exception {
        List<Persona> lista = new ArrayList<>();
        String sql = "SELECT * FROM personas ORDER BY clave ASC";
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new Persona(
                        rs.getInt("clave"),
                        rs.getString("nombre"),
                        rs.getString("direccion"),
                        rs.getString("telefono")
                ));
            }
        }
        return lista;
    }
}
