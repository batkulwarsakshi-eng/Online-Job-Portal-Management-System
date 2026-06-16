package com.jsp.ojpms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jsp.ojpms.Job;
import com.jsp.ojpms.User;
import com.jsp.ojpms.dao.JobDao;

@WebServlet(value = "/editjob")
public class EditJobController extends HttpServlet {

    // GET -> load job into edit form (only if it belongs to the logged-in recruiter)
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User recruiter = (User) req.getSession().getAttribute("user");
        if (recruiter == null) { resp.sendRedirect("login.jsp"); return; }

        int jobId = Integer.parseInt(req.getParameter("jobId"));
        Job job = JobDao.getJobById(jobId);

        // Security: make sure this job belongs to the recruiter
        if (job == null || job.getRecruiter().getId() != recruiter.getId()) {
            resp.sendRedirect("recruiter-jobs");
            return;
        }

        req.setAttribute("job", job);
        req.getRequestDispatcher("recruiter-editjob.jsp").forward(req, resp);
    }

    // POST -> update only the editable fields using a bulk JPQL UPDATE (preserves recruiter)
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User recruiter = (User) req.getSession().getAttribute("user");
        if (recruiter == null) { resp.sendRedirect("login.jsp"); return; }

        int jobId       = Integer.parseInt(req.getParameter("id"));
        String title    = req.getParameter("title");
        String desc     = req.getParameter("description");
        String location = req.getParameter("location");
        double salary   = Double.parseDouble(req.getParameter("salary"));

        JobDao.updateJob(jobId, title, desc, location, salary);
        resp.sendRedirect("recruiter-jobs?msg=updated");
    }
}