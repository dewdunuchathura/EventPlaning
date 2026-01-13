package EventManagement;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.sql.Timestamp;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/EventAddServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
                 maxFileSize = 1024 * 1024 * 10,       // 10MB
                 maxRequestSize = 1024 * 1024 * 50)     // 50MB
public class EventAddServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Set your server directory where images will be stored
    private static final String IMAGE_UPLOAD_DIR = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String location = request.getParameter("location");
        String category = request.getParameter("category");
        String status = request.getParameter("status");
        String eventDateStr = request.getParameter("eventDate");
        String pricingStr = request.getParameter("pricing");

        boolean isTrue = false;
        String fileName = null;

        try {
            // Handle image upload
            Part filePart = request.getPart("mediaImage");
            fileName = extractFileName(filePart);
            String uploadPath = getServletContext().getRealPath("") + File.separator + IMAGE_UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();
            filePart.write(uploadPath + File.separator + fileName);

            // Format fields
            Timestamp eventDate = Timestamp.valueOf(eventDateStr.replace("T", " ") + ":00");
            double pricing = Double.parseDouble(pricingStr);

            isTrue = EventManageControl.insertEvent(title, description, location, category,
                    fileName, status, eventDate, pricing);

        } catch (Exception e) {
            e.printStackTrace();
        }

        if (isTrue) {
            String alertMessage = "Event added successfully!";
            response.getWriter().println("<script>alert('" + alertMessage + "'); window.location.href='EventGetAllServlet';</script>");
        } else {
            RequestDispatcher dispatcher = request.getRequestDispatcher("error.jsp");
            dispatcher.forward(request, response);
        }
    }

    // Helper method to get the uploaded file name
    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String cd : contentDisp.split(";")) {
            if (cd.trim().startsWith("filename")) {
                return cd.substring(cd.indexOf('=') + 2, cd.length() - 1);
            }
        }
        return "default.png";
    }
}
