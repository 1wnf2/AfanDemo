package org.test.demo.user.service.impl;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.test.demo.user.dao.BaseDao;
import org.test.demo.user.service.BaseService;

import java.io.Serializable;

/**
 * @author yc
 */
@Service
public abstract class AbstractBaseServiceImpl<T, ID extends Serializable> implements BaseService<T, ID> {
    /**
     * 抽象方法取得子类对应的dao
     * @return dao对象
     */
    protected abstract BaseDao<T,ID> getDao();

    @Override
    public T get(ID id) {
        return getDao().getOne(id);
    }

    @Override
    public Page<T> findAll(Pageable pageable) {
        return getDao().findAll(pageable);
    }

    @Override
    public void save(T item) {
        getDao().save(item);
    }
}
