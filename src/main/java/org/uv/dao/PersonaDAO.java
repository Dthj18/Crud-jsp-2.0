package org.uv.dao;

import org.uv.model.Persona;
import java.util.List;

public interface PersonaDAO {
    void agregar(Persona persona) throws Exception;
    void modificar(Persona persona) throws Exception;
    void eliminar(int clave) throws Exception;
    List<Persona> listar() throws Exception;
}
