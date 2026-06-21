package com.mycompany.cvform.controller;

import com.mycompany.cvform.model.CV;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

@WebServlet("/CVServlet")
@MultipartConfig 
public class CVServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        
        String education = request.getParameter("education");
        if (education != null) education = education.replace("\n", "<br>");
        
        String summary = request.getParameter("summary");
        
        String skills = request.getParameter("skills");
        if (skills != null) skills = skills.replace("\n", "<br>");

        String experience = request.getParameter("experience");
        if (experience != null) experience = experience.replace("\n", "<br>");

        Part filePart = request.getPart("photo");
        String imagePath = "uploads/default.png"; 

        if (filePart != null && filePart.getSize() > 0) {
            String rawFileName = filePart.getSubmittedFileName();
            
            if (rawFileName != null && !rawFileName.isEmpty()) {
                // Strictly extract ONLY the file name, ignoring all slashes completely
                String fileName = rawFileName;
                int lastIdx = Math.max(fileName.lastIndexOf("\\"), fileName.lastIndexOf("/"));
                if (lastIdx >= 0) {
                    fileName = fileName.substring(lastIdx + 1);
                }
                
                // Force save path straight to target build directory
                String appPath = request.getServletContext().getRealPath("");
                String savePath = appPath + File.separator + "uploads";
                
                File fileSaveDir = new File(savePath);
                if (!fileSaveDir.exists()) {
                    fileSaveDir.mkdirs(); 
                }
                
                File targetFile = new File(fileSaveDir, fileName);
                try (InputStream input = filePart.getInputStream();
                     FileOutputStream output = new FileOutputStream(targetFile)) {
                    
                    byte[] buffer = new byte[4096];
                    int bytesRead;
                    while ((bytesRead = input.read(buffer)) != -1) {
                        output.write(buffer, 0, bytesRead);
                    }
                }
                
                imagePath = "uploads/" + fileName;
            }
        }

        //Map to Model
        CV userCV = new CV();
        userCV.setName(name);
        userCV.setEmail(email);
        userCV.setPhone(phone);
        userCV.setEducation(education);
        userCV.setSkills(skills);
        userCV.setSummary(summary);
        userCV.setExperience(experience);
        userCV.setPhotoPath(imagePath);

        request.setAttribute("cvData", userCV);

        RequestDispatcher rd = request.getRequestDispatcher("/views/result.jsp");
        rd.forward(request, response);
    }
}