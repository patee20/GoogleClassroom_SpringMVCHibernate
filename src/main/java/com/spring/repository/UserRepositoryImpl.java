package com.spring.repository;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.spring.entity.UserEntity;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class UserRepositoryImpl implements UserRepository {

    private final SessionFactory factory;

    public Session getSession() {
        return factory.getCurrentSession();
    }

    @Override
    public Integer saveUser(UserEntity entity) {
        return (Integer) getSession().save(entity);
    }

    @Override
    public UserEntity getById(Integer id) {
        UserEntity user = getSession().get(UserEntity.class, id);
        return user;
    }

    @Override
    public UserEntity getByEmail(String email) {
        Query<UserEntity> query = getSession().createQuery(
            "FROM UserEntity u WHERE u.email = :email", 
            UserEntity.class
        );
        query.setParameter("email", email);
        return query.uniqueResult();
    }

    @Override
    public List<UserEntity> getAllUsers() {
        return getSession()
                .createQuery("FROM UserEntity", UserEntity.class)
                .getResultList();
    }

    @Override
    public void updateUser(UserEntity entity) {
        getSession().merge(entity);
    }

    @Override
    public void deleteUser(Integer id) {
        UserEntity user = getSession().get(UserEntity.class, id);
        if (user != null) {
            getSession().delete(user);
        }
    }
}