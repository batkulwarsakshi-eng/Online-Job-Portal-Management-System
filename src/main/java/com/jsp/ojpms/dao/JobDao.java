package com.jsp.ojpms.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.Query;

import com.jsp.ojpms.Job;
import com.jsp.ojpms.User;
import com.jsp.ojpms.util.JPAUtil;

public class JobDao {

    public static void saveJob(Job job) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        // merge recruiter to avoid re-persisting and resetting role
        User mergedRecruiter = em.merge(job.getRecruiter());
        job.setRecruiter(mergedRecruiter);
        et.begin();
        em.persist(job);
        et.commit();
    }

    public static List<Job> getAllJobs() {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("FROM Job");
        return query.getResultList();
    }

    // Search jobs by title or location (case-insensitive)
    public static List<Job> searchJobs(String keyword) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery(
            "FROM Job j WHERE LOWER(j.title) LIKE ?1 OR LOWER(j.location) LIKE ?1");
        query.setParameter(1, "%" + keyword.toLowerCase() + "%");
        return query.getResultList();
    }

    public static Job getJobById(int id) {
        EntityManager em = JPAUtil.getEm();
        return em.find(Job.class, id);
    }

    public static List<Job> getJobsByRecruiter(int recruiterId) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("FROM Job WHERE recruiter.id = ?1");
        query.setParameter(1, recruiterId);
        return query.getResultList();
    }

    public static long countByRecruiter(int recruiterId) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("SELECT COUNT(j) FROM Job j WHERE j.recruiter.id = ?1");
        query.setParameter(1, recruiterId);
        return (long) query.getSingleResult();
    }

    // Alias used by RecruiterJobsController and recruiter-dashboard.jsp
    public static long countJobsByRecruiter(int recruiterId) {
        return countByRecruiter(recruiterId);
    }

    // Update only the editable fields; preserves recruiter association
    public static void updateJob(int jobId, String title, String description,
                                  String location, double salary) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        Query query = em.createQuery(
            "UPDATE Job SET title=?1, description=?2, location=?3, salary=?4 WHERE id=?5");
        query.setParameter(1, title);
        query.setParameter(2, description);
        query.setParameter(3, location);
        query.setParameter(4, salary);
        query.setParameter(5, jobId);
        query.executeUpdate();
        et.commit();
    }

    // Delete job: remove its applications first to avoid FK violation, then delete job
    public static void deleteJob(int jobId) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        // Must delete child applications first
        Query delApps = em.createQuery("DELETE FROM Application a WHERE a.job.id = ?1");
        delApps.setParameter(1, jobId);
        delApps.executeUpdate();
        // Now safe to delete the job
        Query delJob = em.createQuery("DELETE FROM Job j WHERE j.id = ?1");
        delJob.setParameter(1, jobId);
        delJob.executeUpdate();
        et.commit();
    }
}