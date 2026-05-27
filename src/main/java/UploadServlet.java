
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.sql.*;
import java.io.*;

@WebServlet("/UploadServlet")
@MultipartConfig
public class UploadServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException{
        // yahan CSV file receive karenge
    	try {
    	Part filePart = request.getPart("csvFile");
    	InputStream fileContent = filePart.getInputStream();
    	BufferedReader br = new BufferedReader(new InputStreamReader(fileContent));
    	
        // batch insert karenge
    	
    	// Database connection
    	String url = "jdbc:mysql://localhost:3306/students_data";
    	String username = "root";
    	String password = "soniyabainsla723@";

    	Class.forName("com.mysql.cj.jdbc.Driver");
    	
    	Class.forName("com.mysql.cj.jdbc.Driver");
    	
    	Connection conn = DriverManager.getConnection(url, username, password);
    	String query = "INSERT INTO students VALUES (?,?,?,?,?,?,?)";
    	PreparedStatement stmt = conn.prepareStatement(query);

    	// CSV padhna
    	String line;
    	br.readLine(); // header skip
    	while((line = br.readLine()) != null) {
    	    if(line.trim().isEmpty()) continue;
    	    String[] data = line.split(",");
    	    stmt.setInt(1, Integer.parseInt(data[0]));
    	    stmt.setString(2, data[1]);
    	    stmt.setString(3, data[2]);
    	    stmt.setString(4, data[3]);
    	    stmt.setString(5, data[4]);
    	    stmt.setString(6, data[5]);
    	    stmt.setString(7, data[6]);
    	    stmt.addBatch();
    	}
    	stmt.executeBatch();
    	
    	response.sendRedirect("result.jsp");
    	} catch(SQLException | ClassNotFoundException e) {
    		 throw new ServletException(e);
    	}
        // phir JSP ko data bhejenge
    }
}