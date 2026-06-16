package com.jsp.ojpms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jsp.ojpms.User;
import com.jsp.ojpms.dao.JobDao;

@WebServlet(value = "/deletejob")
public class DeleteJobController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User recruiter = (User) req.getSession().getAttribute("user");
        if (recruiter == null) { resp.sendRedirect("login.jsp"); return; }

        int jobId = Integer.parseInt(req.getParameter("jobId"));
        // deleteJob now handles deleting child applications first (avoids FK error)
        JobDao.deleteJob(jobId);
        resp.sendRedirect("recruiter-jobs?msg=deleted");
    }
}