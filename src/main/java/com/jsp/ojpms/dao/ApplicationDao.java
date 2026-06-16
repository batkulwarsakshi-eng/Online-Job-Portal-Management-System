package com.jsp.ojpms.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.Query;

import com.jsp.ojpms.Application;
import com.jsp.ojpms.util.JPAUtil;

public class ApplicationDao {

    public static void saveApplication(Application application) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        em.persist(application);
        et.commit();
    }

    public static boolean isAlreadyApplied(int uId, int jobId) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("FROM Application WHERE user.id=?1 AND job.id=?2");
        query.setParameter(1, uId);
        query.setParameter(2, jobId);
        List list = query.getResultList();
        return !list.isEmpty();
    }

    // Get all applications by a seeker
    public static List<Application> getApplicationsByUser(int userId) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("FROM Application WHERE user.id=?1");
        query.setParameter(1, userId);
        return query.getResultList();
    }

    // Count applicants for a specific job
    public static long countByJob(int jobId) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("SELECT COUNT(a) FROM Application a WHERE a.job.id=?1");
        query.setParameter(1, jobId);
        return (long) query.getSingleResult();
    }

    // Total applications count for all jobs of a recruiter
    public static long countByRecruiter(int recruiterId) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("SELECT COUNT(a) FROM Application a WHERE a.job.recruiter.id=?1");
        query.setParameter(1, recruiterId);
        return (long) query.getSingleResult();
    }

    // Withdraw / delete application using bulk JPQL DELETE.
    // Using em.remove() caused Hibernate to load the Job entity into the session,
    // which then tried to cascade-delete it and violated the FK constraint.
    // A bulk DELETE query bypasses entity lifecycle management entirely.
    public static void withdrawApplication(int userId, int jobId) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        Query query = em.createQuery(
            "DELETE FROM Application a WHERE a.user.id = ?1 AND a.job.id = ?2");
        query.setParameter(1, userId);
        query.setParameter(2, jobId);
        query.executeUpdate();
        et.commit();
    }

    // Total applications count (all)
    public static long countAll() {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("SELECT COUNT(a) FROM Application a");
        return (long) query.getSingleResult();
    }
}