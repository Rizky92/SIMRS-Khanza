package fungsi;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.MySQLConnection;
import com.mysql.jdbc.ResultSetInternalMethods;
import com.mysql.jdbc.Statement;
import com.mysql.jdbc.StatementInterceptorV2;
import java.sql.SQLException;
import java.util.Properties;

/**
 * Connector/J statement interceptor that lets a {@link PembatalQuerySMC} stop the database work of a closed form.
 *
 * <p>Only work running inside {@link PembatalQuerySMC#jalankan(java.util.concurrent.Callable)} is tracked. While it
 * runs a query, the connection is recorded so the query can be killed, and each result set it gets back is recorded
 * so it can be closed. Once the work is cancelled, its later statements are refused. Driver commands without a
 * statement, such as commit, rollback and autocommit changes, still go through.</p>
 */
public final class PelacakQuerySMC implements StatementInterceptorV2 {
    @Override
    public void init(Connection conn, Properties props) throws SQLException {
    }

    @Override
    public ResultSetInternalMethods preProcess(String sql, Statement interceptedStatement, Connection connection) throws SQLException {
        PembatalQuerySMC.Jalan jalan = PembatalQuerySMC.jalanSaatIni();
        if (jalan == null) {
            return null;
        }

        if (interceptedStatement != null && jalan.isDibatalkan()) {
            throw new SQLException("Query dibatalkan karena form sudah ditutup", "70100");
        }
        if (connection instanceof MySQLConnection) {
            jalan.mulaiKueri((MySQLConnection) connection);
        }
        return null;
    }

    @Override
    public boolean executeTopLevelOnly() {
        return true;
    }

    @Override
    public void destroy() {
    }

    @Override
    public ResultSetInternalMethods postProcess(String sql, Statement interceptedStatement, ResultSetInternalMethods originalResultSet, Connection connection, int warningCount, boolean noIndexUsed, boolean noGoodIndexUsed, SQLException statementException) throws SQLException {
        PembatalQuerySMC.Jalan jalan = PembatalQuerySMC.jalanSaatIni();
        if (jalan != null) {
            jalan.selesaiKueri(interceptedStatement == null ? null : originalResultSet);
        }
        return null;
    }
}
