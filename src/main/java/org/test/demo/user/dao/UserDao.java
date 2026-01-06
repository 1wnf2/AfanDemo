package org.test.demo.user.dao;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.test.demo.user.model.User;

import java.util.List;
import java.util.Optional;

/**
 * 用户数据访问层接口
 * 继承自BaseDao，添加自定义查询方法
 */
public interface UserDao extends BaseDao<User, String> {

    // 账号唯一性校验：判断账号是否存在
    boolean existsByAccount(String account);

    Page<User> findAll(Specification<User> spec, Pageable pageable);

    // 新增：根据 parentId 查询直接孩子（用于递归加载）
    List<User> findByParentId(String parentId);

}