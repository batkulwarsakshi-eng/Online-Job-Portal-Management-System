package com.jsp.ojpms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jsp.ojpms.User;
import com.jsp.ojpms.dao.UserDao;
import com.jsp.ojpms.util.EmailUtil;

@WebServlet("/deleteaccount")
public class DeleteAccountController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        // Send goodbye email
        try {
            String subject = "Account Deleted - EHMS Portal";
            String emailBody =
                "Dear " + user.getName() + ",\n\n" +
                "Your account on the EHMS Job Portal has been permanently deleted.\n\n" +
                "========================================\n" +
                "       ACCOUNT DELETION CONFIRMATION\n" +
                "========================================\n\n" +
                "Name   : " + user.getName() + "\n" +
                "Email  : " + user.getEmail() + "\n" +
                "Role   : " + user.getRole() + "\n\n" +
                "All your data including applications and\n" +
                "posted jobs have been removed from our\n" +
                "system permanently.\n\n" +
                "We're sorry to see you go. If this was a\n" +
                "mistake, please register again at any time.\n\n" +
                "Best Regards,\n" +
                "EHMS Team\n" +
                "========================================";
            EmailUtil.sendEmail(user.getEmail(), subject, emailBody);
        } catch (Exception e) {
            System.out.println("Email sending failed (non-critical): " + e.getMessage());
        }

        // Delete user from DB
        UserDao.deleteUser(user.getId());

        // Invalidate session
        session.invalidate();

        resp.sendRedirect("login.jsp?msg=deleted");
    }
}
