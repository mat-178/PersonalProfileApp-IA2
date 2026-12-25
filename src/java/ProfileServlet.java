/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Kamil Fahmi
 */
@WebServlet(urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    private static final String URL = "jdbc:derby://localhost:1527/PersonalProfileDB";
    private static final String USER = "app";
    private static final String PASS = "app";

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        String studentId = request.getParameter("studentId");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String programme = request.getParameter("programme");
        String[] hobbiesArr = request.getParameterValues("hobbies");
        String intro = request.getParameter("intro");

        String hobbiesText = "None";
        if (hobbiesArr != null && hobbiesArr.length > 0) {
            hobbiesText = String.join(", ", hobbiesArr);
        }

        ProfileBean profile = new ProfileBean(studentId, name, email, programme, hobbiesText, intro);
        List profileList = new ArrayList();

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection conn = DriverManager.getConnection(URL, USER, PASS);

            if ("edit".equals(action) && studentId != null) {
                String sqlFind = "SELECT STUDENT_ID, NAME, EMAIL, PROGRAMME, HOBBIES, INTRO FROM PROFILES WHERE STUDENT_ID = ?";
                PreparedStatement psFind = conn.prepareStatement(sqlFind);
                psFind.setString(1, studentId);
                ResultSet rsFind = psFind.executeQuery();

                if (rsFind.next()) {
                    ProfileBean editProfile = new ProfileBean(
                            rsFind.getString("STUDENT_ID"),
                            rsFind.getString("NAME"),
                            rsFind.getString("EMAIL"),
                            rsFind.getString("PROGRAMME"),
                            rsFind.getString("HOBBIES"),
                            rsFind.getString("INTRO")
                    );
                    request.setAttribute("editProfile", editProfile);
                }
                rsFind.close();
                psFind.close();
                conn.close();

                RequestDispatcher dispatcher = request.getRequestDispatcher("edit.jsp");
                dispatcher.forward(request, response);
                return;
            }

            if ("update".equals(action) && studentId != null && !studentId.trim().isEmpty()) {
                String sqlUpdate = "UPDATE PROFILES SET NAME = ?, EMAIL = ?, PROGRAMME = ?, HOBBIES = ?, INTRO = ? WHERE STUDENT_ID = ?";
                PreparedStatement ps = conn.prepareStatement(sqlUpdate);
                ps.setString(1, profile.getName());
                ps.setString(2, profile.getEmail());
                ps.setString(3, profile.getProgramme());
                ps.setString(4, profile.getHobbies());
                ps.setString(5, profile.getIntro());
                ps.setString(6, profile.getStudentId());
                ps.executeUpdate();
                ps.close();
            } else if (!"view".equals(action) && studentId != null && !studentId.trim().isEmpty()) {
                String sqlInsert = "INSERT INTO PROFILES (STUDENT_ID, NAME, EMAIL, PROGRAMME, HOBBIES, INTRO) VALUES (?, ?, ?, ?, ?, ?)";
                PreparedStatement ps = conn.prepareStatement(sqlInsert);
                ps.setString(1, profile.getStudentId());
                ps.setString(2, profile.getName());
                ps.setString(3, profile.getEmail());
                ps.setString(4, profile.getProgramme());
                ps.setString(5, profile.getHobbies());
                ps.setString(6, profile.getIntro());
                ps.executeUpdate();
                ps.close();
            }

            String search = request.getParameter("search");
            if (search != null && !search.trim().isEmpty()) {
                String sqlSelect = "SELECT STUDENT_ID, NAME, EMAIL, PROGRAMME, HOBBIES, INTRO FROM PROFILES WHERE NAME LIKE ? OR STUDENT_ID LIKE ? OR PROGRAMME LIKE ?";
                PreparedStatement psSearch = conn.prepareStatement(sqlSelect);
                String likeSearch = "%" + search.trim() + "%";
                psSearch.setString(1, likeSearch);
                psSearch.setString(2, likeSearch);
                psSearch.setString(3, likeSearch);
                ResultSet rs = psSearch.executeQuery();
                while (rs.next()) {
                    ProfileBean item = new ProfileBean(
                            rs.getString("STUDENT_ID"),
                            rs.getString("NAME"),
                            rs.getString("EMAIL"),
                            rs.getString("PROGRAMME"),
                            rs.getString("HOBBIES"),
                            rs.getString("INTRO")
                    );
                    profileList.add(item);
                }
                rs.close();
                psSearch.close();
                request.setAttribute("searchKeyword", search.trim());
            } else {
                String sqlSelect = "SELECT STUDENT_ID, NAME, EMAIL, PROGRAMME, HOBBIES, INTRO FROM PROFILES";
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sqlSelect);
                while (rs.next()) {
                    ProfileBean item = new ProfileBean(
                            rs.getString("STUDENT_ID"),
                            rs.getString("NAME"),
                            rs.getString("EMAIL"),
                            rs.getString("PROGRAMME"),
                            rs.getString("HOBBIES"),
                            rs.getString("INTRO")
                    );
                    profileList.add(item);
                }
                rs.close();
                stmt.close();
            }

            conn.close();

        } catch (ClassNotFoundException | SQLException ex) {
            request.setAttribute("dbError", ex.getMessage());
        }

        request.setAttribute("profile", profile);
        request.setAttribute("profileList", profileList);

        String targetPage = "view".equals(action) ? "viewProfiles.jsp" : "profile.jsp";
        RequestDispatcher dispatcher = request.getRequestDispatcher(targetPage);
        dispatcher.forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}