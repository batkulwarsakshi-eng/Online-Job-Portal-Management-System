package com.jsp.ojpms.controller;

import java.io.IOException;
import java.util.List;

import javax.persistence.EntityManager;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jsp.ojpms.Application;
import com.jsp.ojpms.Job;
import com.jsp.ojpms.User;
import com.jsp.ojpms.dao.ApplicationDao;
import com.jsp.ojpms.dao.JobDao;
import com.jsp.ojpms.util.EmailUtil;
import com.jsp.ojpms.util.JPAUtil;

@WebServlet("/applyjob")
public class ApplyJobController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String stringId = req.getParameter("jobId");
        int id = Integer.parseInt(stringId);

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        EntityManager em = JPAUtil.getEm();
        Job job = em.find(Job.class, id);

        if (ApplicationDao.isAlreadyApplied(user.getId(), job.getId())) {
            // Already applied - go back to viewjob with error
            List<Job> list = JobDao.getAllJobs();
            req.setAttribute("jobs", list);
            req.setAttribute("appliedId", id);
            req.setAttribute("error", "You have already applied for this job.");
            req.getRequestDispatcher("viewjob.jsp").forward(req, resp);
        } else {
            // Save application
            Application application = new Application();
            application.setJob(job);
            application.setUser(user);
            ApplicationDao.saveApplication(application);

            // Send emails in background thread so it does not block
            final User finalUser = user;
            final Job finalJob = job;
            new Thread(() -> {
                try {
                    String subject = "Application for " + finalJob.getTitle();
                    String message = "Hello " + finalUser.getName() + ",\n\nYou have successfully applied for: "
                            + finalJob.getTitle() + " - Location: " + finalJob.getLocation()
                            + "\n\nWe will notify you soon.\n\nBest Regards\nEHMS Team";
                    EmailUtil.sendEmail(finalUser.getEmail(), subject, message);

                    User recruiter = finalJob.getRecruiter();
                    String rSubject = "New Application for " + finalJob.getTitle();
                    String rMessage = "Hello,\n\nNew candidate applied.\n\nName: " + finalUser.getName()
                            + "\nEmail: " + finalUser.getEmail()
                            + "\n\nPlease login to review.\n\nBest Regards\nEHMS Team";
                    EmailUtil.sendEmail(recruiter.getEmail(), rSubject, rMessage);
                } catch (Exception e) {
                    System.out.println("Email error: " + e.getMessage());
                }
            }).start();

            resp.sendRedirect("myapplications");
        }
    }
}