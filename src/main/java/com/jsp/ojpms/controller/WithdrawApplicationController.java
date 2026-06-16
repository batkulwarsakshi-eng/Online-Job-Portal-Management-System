package com.jsp.ojpms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jsp.ojpms.User;
import com.jsp.ojpms.dao.ApplicationDao;

@WebServlet("/withdraw")
public class WithdrawApplicationController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        handle(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        handle(req, resp);
    }

    private void handle(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        // Only JOB_SEEKER can withdraw
        if (!"JOB_SEEKER".equals(user.getRole())) {
            resp.sendRedirect("recruiter-dashboard.jsp");
            return;
        }
        String jobIdParam = req.getParameter("jobId");
        if (jobIdParam == null || jobIdParam.isEmpty()) {
            resp.sendRedirect("myapplications?msg=error");
            return;
        }
        int jobId = Integer.parseInt(jobIdParam);
        ApplicationDao.withdrawApplication(user.getId(), jobId);
        resp.sendRedirect("myapplications?msg=withdrawn");
    }
}
