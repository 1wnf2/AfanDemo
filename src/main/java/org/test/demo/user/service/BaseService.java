package org.test.demo.user.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.io.Serializable;

/**
 * @author yc
 */
public interface BaseService<T,ID extends Serializable> {
    /**
     * 通过ID获取对象
     * @param id id
     * @return 获取的对象或null
     */
    T get(ID id);

    /**
     * 返回分页对象
     * @param pageable 分页参数
     * @return 分页对象
     */
    Page<T> findAll(Pageable pageable);

    /**
     * 保存Model
     * @param item 要保存的对象
     */
    void save(T item);
}
