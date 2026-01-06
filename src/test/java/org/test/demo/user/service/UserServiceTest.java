package org.test.demo.user.service;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.transaction.annotation.Transactional;
import org.test.demo.user.model.User;

import javax.annotation.Resource;
import java.text.ParseException;

@SpringBootTest
@Transactional
class UserServiceTest {

    @Resource
    private UserService userService;
    //测试_add
    @Test
    public void testAddUser() throws ParseException {
        /*User user = new User();
        user.setName("afan");
        user.setPassword("12344");
        // 1. 定义日期格式（yyyy-MM-dd 是常用的年月日格式）
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        // 2. 解析字符串为 Date 对象（示例：2000年1月1日）
        Date birthday = sdf.parse("2000-01-01");
        user.setBirthday(birthday);
        user.setGender("男");
        user.setIdCard("3216745264748");
        Date createDate = sdf.parse("2025-12-28");
        user.setCreateTime(createDate.getTime()); // Date转Long时间戳
        user.setUpdateTime(createDate.getTime());
        user.setUserRole(0);
        userService.save(user);
        System.out.println(user.getId());*/
    }

    @Test
    public void addUser() {
        User user = new User();

    }

    @Test
    void editUser() {

    }

    @Test
    void deleteUser() {
    }

    @Test
    void batchDelete() {
    }

    @Test
    void findPage() {
    }

    @Test
    void findById() {
    }

    @Test
    void checkAccount() {
    }

    @Test
    void buildTree() {
    }
}