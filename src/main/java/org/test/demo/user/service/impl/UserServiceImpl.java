package org.test.demo.user.service.impl;

import cn.hutool.crypto.digest.DigestUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;
import org.test.demo.user.dao.BaseDao;
import org.test.demo.user.dao.UserDao;
import org.test.demo.user.model.User;
import org.test.demo.user.utils.TreeBuildUtil;
import org.test.demo.user.vo.PageResult;
import org.test.demo.user.service.UserService;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import javax.persistence.criteria.Predicate; // 用于动态查询的Predicate
import java.util.ArrayList; // 用于创建Predicate列表
import javax.annotation.Resource;
import java.util.Arrays;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@Transactional(rollbackFor = Exception.class)
@Slf4j
public class UserServiceImpl extends AbstractBaseServiceImpl<User,String> implements UserService {
    @Override
    protected BaseDao<User, String> getDao() {
        return userDao;
    }

    @Resource
    private UserDao userDao;

    /**
     * todo 添加用户add
     */
    @Override
    public void addUser(User user) {
        if (userDao.existsByAccount(user.getAccount())) {
            throw new RuntimeException("账号已存在");
        }

        final String SALT = "afan";
        String encryptPwd = DigestUtil.sha1Hex((SALT + user.getPassword()).getBytes());
        user.setPassword(encryptPwd);

        user.setId(UUID.randomUUID().toString().replace("-", ""));
        user.setParentId(user.getParentId() == null ? "0" : user.getParentId());

        long currentTime = System.currentTimeMillis();
        user.setCreateTime(currentTime);
        user.setUpdateTime(currentTime);

        userDao.save(user);
        log.info("用户新增成功，账号：{}，ID：{}", user.getAccount(), user.getId());
    }

    /**
     * todo 修改用户edit
     *
     */
    @Override
    public void editUser(User user) {
        // todo 1. 先查询原数据，处理null风险（确保oldUser非空）
        User oldUser = findById(user.getId());
        if (oldUser == null) {
            throw new RuntimeException("用户不存在，无法修改");
        }

        // todo 2. 校验账号（若修改了账号，需排除自身）
        if (!oldUser.getAccount().equals(user.getAccount())
                && userDao.existsByAccount(user.getAccount())) {
            throw new RuntimeException("账号已存在");
        }

        // todo 3. 密码处理：有值则加密更新，无值则保留原密码（简化逻辑，移除冗余）
        if (StringUtils.hasText(user.getPassword())) {
            final String SALT = "afan";
            String encryptPwd = DigestUtil.sha1Hex(SALT + user.getPassword());
            oldUser.setPassword(encryptPwd);
        }
        // 无else分支：密码为空时，不做任何操作，自动保留原密码

        // todo 4. 更新字段（移除账号赋值，复用原createTime，仅修改其他可编辑字段）
        oldUser.setName(user.getName());
        oldUser.setSex(user.getSex());
        oldUser.setBirthday(user.getBirthday());
        oldUser.setIdCard(user.getIdCard());
        oldUser.setParentId(user.getParentId() == null ? "0" : user.getParentId());
        // 核心：保留原createTime，只更新updateTime
        oldUser.setUpdateTime(System.currentTimeMillis());

        // todo 5. 保存更新后的原用户
        userDao.save(oldUser);
    }

    /**
     * todo 删除用户delete！！！！！！递归删除，删除父节点子节点一并删掉了，要
     */
    @Override
    public void deleteUser(String id) {
        User oldUser = findById(id);

        //todo 递归删除，先递归删除所有子节点
        deleteChildren(id);

        // 再删除自己
        userDao.deleteById(id);

        // 删除用户日志
        log.info("用户删除成功，ID：{}", id);
    }

    /**
     * todo 批量删除
     */
    @Override
    public void batchDelete(String ids) {
        List<String> idList = Arrays.stream(ids.split(","))
                .map(String::trim)
                .collect(Collectors.toList());
        userDao.deleteAllById(idList);
    }
    /**
     * todo 分页查询方法-按照时间进行降序排序
     */
    public Page<User> findPage(Integer pageNum, Integer pageSize) {
        // 构建分页参数
        Pageable pageable = PageRequest.of(
                pageNum - 1,  // 页码（JPA从0开始，所以减1）
                pageSize ,   // 每页大小
                Sort.by(Sort.Direction.DESC, "createTime")  // 排序规则
        );
        // 使用分页查询
        return userDao.findAll(pageable);
    }

    /**
     * todo 带条件的分页查询
     */
    public PageResult<User> findPage(Integer pageNum, Integer pageSize,
                               String account, String name, String sex) {

        // 判断是否有搜索条件
        boolean hasSearchCondition = StringUtils.hasText(account)
                || StringUtils.hasText(name)
                || StringUtils.hasText(sex);

        Pageable pageable = PageRequest.of(
                pageNum - 1,
                pageSize,
                Sort.by(Sort.Direction.DESC, "createTime")
        );
        Page<User> page;
        List<User> records;

        if(hasSearchCondition){
            // ==================== 搜索模式：查询所有匹配的用户（扁平，不限制parentId） ====================
            Specification<User> spec = (root, query, cb) -> {
                List<Predicate> predicates = new ArrayList<>();

                // 注意：这里不再强制 parentId = "0"
                if (StringUtils.hasText(account)) {
                    predicates.add(cb.like(root.get("account"), "%" + account + "%"));
                }
                if (StringUtils.hasText(name)) {
                    predicates.add(cb.like(root.get("name"), "%" + name + "%"));
                }
                if (StringUtils.hasText(sex)) {
                    predicates.add(cb.equal(root.get("sex"), sex));
                }

                return cb.and(predicates.toArray(new Predicate[0]));
            };

            page = userDao.findAll(spec, pageable);
            records = page.getContent();

            // 搜索模式：返回扁平列表，不组装 children（前端会平铺显示）
            // 可选：如果你想让前端知道这是搜索结果，也可以不设 children
            for (User user : records) {
                user.setChildren(null); // 明确清空，避免误解
            }
        }else{
            // ==================== 默认模式：只查顶级节点并组装完整树 ====================
            Specification<User> spec = (root, query, cb) -> {
                List<Predicate> predicates = new ArrayList<>();

                predicates.add(cb.equal(root.get("parentId"), "0")); // 只查顶级

                return cb.and(predicates.toArray(new Predicate[0]));
            };

            Page<User> rootPage = userDao.findAll(spec, pageable);
            records = rootPage.getContent();

            // 为每个顶级节点递归加载所有子节点
            for (User root : records) {
                List<User> children = loadAllChildren(root.getId());
                root.setChildren(children != null ? children : new ArrayList<>());
            }

            page = rootPage; // total 仍然是顶级节点总数
        }
        // 3. 组装分页结果 - records = 带完整子树的顶级列表, 组装分页结果，替换为树形数据
        // total = 顶级总数（不计子级）
        PageResult<User> result = PageResult.build(page);
        result.setRecords(records);
        return result;
    }

    /**
     * todo 根据id去寻找用户
     */
    @Override
    public User findById(String id) {
        return userDao.findById(id).orElseThrow(() -> {
            log.error("根据ID查询用户不存在，ID：{}", id);
            return new RuntimeException("用户不存在！");
        });
    }

    /**
     * todo 检查账号是否存在
     */
    @Override
    public boolean checkAccount(String account) {
        return userDao.existsByAccount(account);
    }
    
    @Override
    public List<User> findAll() {
        return userDao.findAll();
    }

    // todo 新增私有方法：递归加载所有孩子
    private List<User> loadAllChildren(String parentId) {
        // 查询直接孩子（无条件，完整）
        List<User> children = userDao.findByParentId(parentId);
        if(children==null){
            children=new ArrayList<>();
        }
        // 递归为每个孩子加载孙子等
        for (User child : children) {
            child.setChildren(loadAllChildren(child.getId()));
        }
        return children;
    }

    // todo 删除孩子新增私有方法
    private void deleteChildren(String parentId) {
        List<User> children = userDao.findByParentId(parentId);
        for (User child : children) {
            deleteChildren(child.getId());  // 先删孙子
            userDao.deleteById(child.getId());
        }
    }
}
