package org.test.demo.user.service;

import org.springframework.data.domain.Page;
import org.test.demo.user.model.User;
import org.test.demo.user.vo.PageResult;

import java.util.List;

/**
 * 用户服务接口
 * 扩展BaseService,提供用户管理功能
 */
public interface UserService extends BaseService<User,String>{

    // 新增用户（密码自动SHA1加密）
    void addUser(User user);
    // 修改用户（密码传值则加密更新，不传则不更新）
    void editUser(User user);
    // 单条删除
    void deleteUser(String id);

    // 批量删除
    void batchDelete(String ids);
    //基本分页查询
    Page<User> findPage(Integer pageNum, Integer pageSize);
    // 多条件分页查询（账号模糊、姓名模糊、性别精确）+ 创建时间倒序
    PageResult<User> findPage(Integer pageNum, Integer pageSize, String account, String name, String sex);
    // 根据ID查询用户
    User findById(String id);
    // 账号唯一性校验
    boolean checkAccount(String account);
    // 获取所有用户列表
    List<User> findAll();

}
