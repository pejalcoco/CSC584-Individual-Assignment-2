
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

        private final String DB_URL = "jdbc:derby://localhost:1527/StudentProfilesDB";
        private final String DB_USER = "app";
        private final String DB_PASS = "app";
        
        private Connection getConnection() throws SQLException, ClassNotFoundException{
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
        }
        
    // Process HTTP POST requests sent from index.html
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        ProfileBean profile = new ProfileBean();
        profile.setStudentID(request.getParameter("studentID"));
        profile.setName(request.getParameter("name"));
        profile.setProgramme(request.getParameter("programme"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("introduction"));
        
        String sql = "INSERT INTO PROFILE (STUDENTID, NAME, PROGRAMME, EMAIL, HOBBIES, INTRODUCTION) VALUES (?, ?, ?, ?, ?, ?) ";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)){
            
            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());
            ps.executeUpdate();
        } catch (Exception e){
            e.printStackTrace();
            
            
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println("<h3 style='color:red;'>Database Insert Error: " + e.getMessage() + "</h3>");
            response.getWriter().println("<a href='index.html'>Back to Form</a>");
            return;
        }
            
            
        request.setAttribute("profile", profile);
        request.getRequestDispatcher("ProfileInfo.jsp").forward(request, response);
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
            String action = request.getParameter("action");
            String deleteId = request.getParameter("studentID");
            
            if("edit".equals(action) && deleteId != null && !deleteId.isEmpty()){
                String editSql = "SELECT * FROM PROFILE WHERE STUDENTID = ?";
                try(Connection conn = getConnection();
                    PreparedStatement ps = conn.prepareStatement(editSql)){
                    ps.setString(1, deleteId);
                    try(ResultSet rs = ps.executeQuery()){
                        if(rs.next()){
                            ProfileBean p = new ProfileBean();
                            p.setStudentID(rs.getString("STUDENTID"));
                            p.setName(rs.getString("NAME"));
                            p.setProgramme(rs.getString("PROGRAMME"));
                            p.setEmail(rs.getString("EMAIL"));
                            p.setHobbies(rs.getString("HOBBIES"));
                            p.setIntroduction(rs.getString("INTRODUCTION"));
                            
                            request.setAttribute("profile", p);
                            request.getRequestDispatcher("editProfile.jsp").forward(request, response);
                            return; // <-- Berhenti di sini supaya terus buka borang editProfile.jsp
                        }
                    }
                } catch (Exception e){
                    e.printStackTrace();
                }
            }
            
            if("delete".equals(action) && deleteId != null && !deleteId.isEmpty()){
                String deleteSql = "DELETE FROM PROFILE WHERE STUDENTID = ?";
                
                try(Connection conn = getConnection();
                    PreparedStatement ps = conn.prepareStatement(deleteSql)){
                    ps.setString(1, deleteId);
                    int rowsDeleted = ps.executeUpdate();
                    if(rowsDeleted > 0){
                       request.setAttribute("statusMsg", "Profile(" + deleteId +
                                ") has been deleted");
                    }
                }catch (Exception e){
                    e.printStackTrace();
                }
            }
            
            List<String> programmeList = new ArrayList<>();
            List<String> hobbyList = new ArrayList<>();
            try (Connection conn = getConnection()) {
                try (PreparedStatement psProg = conn.prepareStatement("SELECT DISTINCT PROGRAMME FROM PROFILE WHERE PROGRAMME IS NOT NULL ORDER BY PROGRAMME");
                     ResultSet rsProg = psProg.executeQuery()) {
                    while (rsProg.next()) {
                        programmeList.add(rsProg.getString("PROGRAMME"));
                    }
                }
                try (PreparedStatement psHob = conn.prepareStatement("SELECT DISTINCT HOBBIES FROM PROFILE WHERE HOBBIES IS NOT NULL ORDER BY HOBBIES");
                     ResultSet rsHob = psHob.executeQuery()) {
                    while (rsHob.next()) {
                        hobbyList.add(rsHob.getString("HOBBIES"));
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            request.setAttribute("programmeList", programmeList);
            request.setAttribute("hobbyList", hobbyList);
            
            
            String keyword = request.getParameter("keyword");
            String filterProgramme = request.getParameter("programme");
            String filterHobby = request.getParameter("hobbies");
            
            boolean hasSearch = (keyword != null && !keyword.trim().isEmpty());
            boolean hasProg = (filterProgramme != null && !filterProgramme.trim().isEmpty());
            boolean hasHobby = (filterHobby != null && filterHobby.trim().isEmpty());
            
            List<ProfileBean> profileList = new ArrayList<>();
            StringBuilder sqlBuilder = new StringBuilder ("SELECT * FROM PROFILE WHERE 1=1");
            List<String> params = new ArrayList<>();
            
           if (hasSearch) {
                sqlBuilder.append(" AND (UPPER(STUDENTID) LIKE ? OR UPPER(NAME) LIKE ?)");
                String pattern = "%" + keyword.trim().toUpperCase() + "%";
                params.add(pattern);
                params.add(pattern);
            }
            if (hasProg) { 
                sqlBuilder.append(" AND PROGRAMME = ?");
                params.add(filterProgramme.trim());
            }
            if (hasHobby) { 
                sqlBuilder.append(" AND HOBBIES = ?");
                params.add(filterHobby.trim());
            }
            
            try (Connection conn = getConnection();
                 PreparedStatement ps = conn.prepareStatement (sqlBuilder.toString())){
                
                for (int i = 0; i < params.size(); i++) { // <-- TUKAR: Masukkan semua parameter secara automatik
                    ps.setString(i + 1, params.get(i));
                }
                
                try(ResultSet rs = ps.executeQuery()) {
                
                while (rs.next()){
                    ProfileBean p = new ProfileBean();
                           p.setStudentID(rs.getString("STUDENTID"));
                           p.setName(rs.getString("NAME"));
                           p.setProgramme(rs.getString("PROGRAMME"));
                           p.setEmail(rs.getString("EMAIL"));
                           p.setHobbies(rs.getString("HOBBIES"));
                           p.setIntroduction(rs.getString("INTRODUCTION"));
                           profileList.add(p);
                }
                
                }}  catch (Exception e){
                    e.printStackTrace();
                    }
            request.setAttribute("profileList", profileList);
            request.getRequestDispatcher("viewProfile.jsp").forward(request, response);
    }
}
    
        
