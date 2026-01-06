package org.test.demo.user.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.repository.NoRepositoryBean;

import java.io.Serializable;


/**
 * @author 王小凡
 * 基础 Dao 泛型接口
 * 1.  添加 @NoRepositoryBean 注解：禁止 Spring 为该接口创建 Bean
 * 2.  使用泛型 T（具体实体类，如 User）、ID（主键类型，如 String）
 * 3.  继承 JpaRepository（基础 CRUD）和 JpaSpecificationExecutor（动态查询，可选）
 */
@NoRepositoryBean
public interface BaseDao<T,ID extends Serializable> extends JpaRepository<T,ID> {
}
