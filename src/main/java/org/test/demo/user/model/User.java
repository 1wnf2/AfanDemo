package org.test.demo.user.model;
import lombok.Data;
import org.test.demo.user.utils.TreeBuildUtil;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Table;
import javax.persistence.Transient;
import java.util.ArrayList;
import java.util.List;

/*
* @author 王小凡
* 用户实体类
* */
@Entity
@Table(name = "t_user")
@Data
public class User extends AbstractEntity implements TreeBuildUtil.TreeNode<User>{

    /**
     * 账号，3~20位字母数字下划线，唯一不可重复
     */
    @Column(name = "account",nullable = false,unique = true,length = 20)
    private String account;

    /**
     * 密码，sha1加密后密文存储，固定40位长度
     */
    @Column(name = "password",nullable = false,length = 40)
    private String password;
    /**
     * 用户姓名，必填项
     */
    @Column(name = "name",nullable = false,length = 20)
    private String name;
    /**
     * 性别 男/女
     */
    @Column(name = "sex",length = 2)
    private String sex;
    /**
     * 生日 日期格式
     */
    @Column(name = "birthday")
    private String birthday;

    /**
     * 身份证号，非必填
     */
    @Column(name = "id_card",length = 18)
    private String idCard;

    /**
     * 父节点ID，树状结构核心字段
     * 顶级结点默认值为0，子节点填写父用户的主键
     */
    @Column(name = "parent_id",nullable = false)
    private String parentId;

    @Override
    public String getId() {
        return id;
    }

    @Override
    public String getParentId() {
        return parentId;
    }
    /**
     * 树状结构子节点集
     */
    @Transient
    private List<User> children;

    @Override
    @Transient  // ← 关键：加在这里！告诉 Hibernate 忽略这个 getter
    public List<User> getChildren() {
        return children == null ? new ArrayList<>() : children;
    }

    @Override
    public void setChildren(List<User> children) {
        this.children = children;
    }

    public User() {
        this.children = new ArrayList<>();
    }

}
