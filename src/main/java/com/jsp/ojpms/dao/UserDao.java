package com.jsp.ojpms.dao;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.Query;

import com.jsp.ojpms.User;
import com.jsp.ojpms.util.JPAUtil;

public class UserDao {

    public static void save(User user) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        em.persist(user);
        et.commit();
    }

    public static User getUser(String email, String password) {
        try {
            EntityManager em = JPAUtil.getEm();
            Query query = em.createQuery("FROM User WHERE email=?1 AND password=?2");
            query.setParameter(1, email);
            query.setParameter(2, password);
            return (User) query.getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }

    public static boolean updatePassword(String email, String password) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        Query query = em.createQuery("UPDATE User SET password=?1 WHERE email=?2");
        query.setParameter(1, password);
        query.setParameter(2, email);
        int update = query.executeUpdate();
        et.commit();
        return update > 0;
    }

    public static void updateProfile(User user) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        User dbUser = em.find(User.class, user.getId());
        dbUser.setEmail(user.getEmail());
        dbUser.setName(user.getName());
        dbUser.setPassword(user.getPassword());
        et.begin();
        em.merge(dbUser);
        et.commit();
    }

    // Total users count
    public static long countAll() {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("SELECT COUNT(u) FROM User u");
        return (long) query.getSingleResult();
    }

    // Count by role
    public static long countByRole(String role) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("SELECT COUNT(u) FROM User u WHERE u.role=?1");
        query.setParameter(1, role);
        return (long) query.getSingleResult();
    }

    // Delete user account and all related data
    public static void deleteUser(int userId) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        // Delete all applications by this user first
        Query delApps = em.createQuery("DELETE FROM Application WHERE user.id=?1");
        delApps.setParameter(1, userId);
        delApps.executeUpdate();
        // Delete all jobs posted by this recruiter (and their applications)
        Query getJobs = em.createQuery("FROM Job WHERE recruiter.id=?1");
        getJobs.setParameter(1, userId);
        java.util.List jobs = getJobs.getResultList();
        for (Object job : jobs) {
            com.jsp.ojpms.Job j = (com.jsp.ojpms.Job) job;
            Query delJobApps = em.createQuery("DELETE FROM Application WHERE job.id=?1");
            delJobApps.setParameter(1, j.getId());
            delJobApps.executeUpdate();
        }
        Query delJobs = em.createQuery("DELETE FROM Job WHERE recruiter.id=?1");
        delJobs.setParameter(1, userId);
        delJobs.executeUpdate();
        // Finally delete the user
        User user = em.find(User.class, userId);
        if (user != null) em.remove(user);
        et.commit();
    }
}