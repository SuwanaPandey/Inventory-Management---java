import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.*;

@WebServlet("/user")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024, // 1MB (temporary storage before writing to disk)
        maxFileSize = 1024 * 1024 * 5,   // 5MB (maximum allowed file size)
        maxRequestSize = 1024 * 1024 * 10 // 10MB (maximum request size)
)
public class UserServlet extends HttpServlet {
    @Override
    public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        System.out.println("Hello");
        RequestDispatcher requestDispatcher = req.getRequestDispatcher("user.jpg");
        requestDispatcher.forward(req, res);
    }

    @Override
    public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        Part filePart = req.getPart("image");
        String fileName = filePart.getSubmittedFileName();
        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if(!uploadDir.exists()) {
            uploadDir.mkdir();
        }
        String filePath = uploadPath + File.separator + fileName;
        filePart.write(filePath);

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String gender = req.getParameter("gender");
        String course = req.getParameter("course");
        String address = req.getParameter("address");


        req.setAttribute("imagePathJ", "uploads/" + fileName);
        req.setAttribute("nameJ", name);
        req.setAttribute("emailJ", email);
        req.setAttribute("addressJ", address);
        req.setAttribute("genderJ", gender);
        req.setAttribute("courseJ", course);
        req.setAttribute("genderJ", gender);
        RequestDispatcher requestDispatcher = req.getRequestDispatcher("profile.jsp");
        requestDispatcher.forward(req, res);
    }
}