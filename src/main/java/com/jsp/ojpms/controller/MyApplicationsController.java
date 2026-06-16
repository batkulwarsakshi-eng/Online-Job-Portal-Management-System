package com.jsp.ojpms.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jsp.ojpms.Application;
import com.jsp.ojpms.User;
import com.jsp.ojpms.dao.ApplicationDao;

@WebServlet("/myapplications")
public class MyApplicationsController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        List<Application> applications = ApplicationDao.getApplicationsByUser(user.getId());
        req.setAttribute("applications", applications);
        req.getRequestDispatcher("my-applications.jsp").forward(req, resp);
    }
}
