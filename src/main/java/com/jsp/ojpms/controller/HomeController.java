package com.jsp.ojpms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jsp.ojpms.dao.JobDao;
import com.jsp.ojpms.dao.UserDao;

@WebServlet("/home")
public class HomeController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        long totalUsers     = UserDao.countAll();
        long totalSeekers   = UserDao.countByRole("JOB_SEEKER");
        long totalRecruiters= UserDao.countByRole("RECRUITER");
        long totalJobs      = JobDao.getAllJobs().size();

        req.setAttribute("totalUsers",      totalUsers);
        req.setAttribute("totalSeekers",    totalSeekers);
        req.setAttribute("totalRecruiters", totalRecruiters);
        req.setAttribute("totalJobs",       totalJobs);

        req.getRequestDispatcher("home.jsp").forward(req, resp);
    }
}
