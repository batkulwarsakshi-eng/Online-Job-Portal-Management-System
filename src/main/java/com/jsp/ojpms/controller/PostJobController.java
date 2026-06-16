package com.jsp.ojpms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jsp.ojpms.Job;
import com.jsp.ojpms.User;
import com.jsp.ojpms.dao.JobDao;
import com.jsp.ojpms.util.EmailUtil;

@WebServlet(value = "/postjob")
public class PostJobController extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String title       = req.getParameter("title");
        String description = req.getParameter("description");
        String location    = req.getParameter("location");
        String salary      = req.getParameter("salary");

        System.out.println(title);
        System.out.println(description);
        System.out.println(location);
        System.out.println(salary);

        Job job = new Job();
        job.setTitle(title);
        job.setDescription(description);
        job.setLocation(location);
        job.setSalary(Double.parseDouble(salary));

        HttpSession session = req.getSession();
        User recruiter = (User) session.getAttribute("user");
        job.setRecruiter(recruiter);
        JobDao.saveJob(job);

        // Send confirmation email to the recruiter
        try {
            String subject = "Job Posted Successfully - EHMS Portal";
            String emailBody =
                "Dear " + recruiter.getName() + ",\n\n" +
                "Your job has been posted successfully on the EHMS Job Portal.\n\n" +
                "========================================\n" +
                "        JOB POSTING CONFIRMATION\n" +
                "========================================\n\n" +
                "Job Title    : " + title + "\n" +
                "Location     : " + location + "\n" +
                "Salary       : Rs. " + salary + " LPA\n" +
                "Description  : " + description + "\n\n" +
                "----------------------------------------\n" +
                "Your job listing is now live and visible\n" +
                "to all job seekers on the EHMS portal.\n" +
                "----------------------------------------\n\n" +
                "You can manage your posted jobs from the\n" +
                "Recruiter Dashboard > My Jobs section.\n\n" +
                "Thank you for using EHMS Job Portal!\n\n" +
                "Best Regards,\n" +
                "EHMS Team\n" +
                "========================================";
            EmailUtil.sendEmail(recruiter.getEmail(), subject, emailBody);
        } catch (Exception e) {
            System.out.println("Email sending failed (non-critical): " + e.getMessage());
        }

        resp.sendRedirect("recruiter-jobs?msg=posted");
    }
}