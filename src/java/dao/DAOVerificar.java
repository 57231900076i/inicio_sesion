package dao;

import conexion.ConexionMySQL;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class DAOVerificar
{
    private Connection con;
    private PreparedStatement ps;

    public boolean verificarCodigo(String correo, String codigo)
    {
        String sql = "UPDATE usuarios SET verificado = 1 WHERE correo = ? AND codigo = ?";
        try
        {
            con = ConexionMySQL.getConnection();
            ps  = con.prepareStatement(sql);
            ps.setString(1, correo);
            ps.setString(2, codigo);
            int filas = ps.executeUpdate();
            ps.close();
            con.close();
            return filas > 0;
        }
        catch (SQLException e)
        {
            return false;
        }
    }
}