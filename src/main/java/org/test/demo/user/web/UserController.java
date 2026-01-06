package org.test.demo.user.web;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.test.demo.user.model.User;
import org.test.demo.user.vo.PageResult;
import org.test.demo.user.service.UserService;
import javax.annotation.Resource;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


@Controller
@RequestMapping("/user")
public class UserController {

    @Resource
    private UserService userService;

    // todo 访问用户列表页，直接返回列表数据
    @GetMapping("/list")
    public String toUserList(@RequestParam(defaultValue = "1") Integer pageNum,
                             @RequestParam(defaultValue = "10") Integer pageSize,
                             @RequestParam(required = false) String account,
                             @RequestParam(required = false) String name,
                             @RequestParam(required = false) String sex,
                             Model model){
        try {
            // 1.调用Service获取分页数据
            PageResult<User> pageResult = userService.findPage(pageNum, pageSize, account, name, sex);
            // 2.创建Map存储分页数据
            Map<String, Object> pageData = new HashMap<>();
            pageData.put("list", pageResult.getRecords());
            pageData.put("pageNum", pageResult.getPageNum());
            pageData.put("pageSize", pageResult.getPageSize());
            pageData.put("totalCount", pageResult.getTotal());
            long totalPage = (pageResult.getTotal() + pageResult.getPageSize() - 1) / pageResult.getPageSize();
            pageData.put("totalPage", totalPage);
            //3. 将数据存入Model
            model.addAttribute("users", pageResult.getRecords());
            model.addAttribute("pageNum", pageNum);
            model.addAttribute("pageSize", pageSize);
            model.addAttribute("totalCount", pageResult.getTotal());
            model.addAttribute("totalPage", totalPage);
            model.addAttribute("account", account);
            model.addAttribute("name", name);
            model.addAttribute("sex", sex);
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("errorMsg", "查询失败：" + e.getMessage());
        }
        return "user/user_list";
    }

    // todo 新增用户 - 接收前端表单参数-tool
    @PostMapping("/add")
    public String addUser(User user,  @RequestParam(required = false)  String parentId, Model model) {

        try {
            // 兼容参数为空的场景，手动赋值为0
            if (parentId == null || parentId.trim().isEmpty()) {
                parentId = "0";
            }
            user.setParentId(parentId);
            
            // 账号唯一性验证
            if (userService.checkAccount(user.getAccount())) {
                model.addAttribute("errorMsg", "新增失败：账号已存在");
                model.addAttribute("user", user);
                model.addAttribute("parentId", parentId);
                return "user/user_add";
            }

            userService.addUser(user);
            return "redirect:/user/list";
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("errorMsg", "新增失败：" + e.getMessage());
            // 回显表单数据
            model.addAttribute("user", user);
            model.addAttribute("parentId", parentId);
            return "user/user_add";
        }
    }
    // todo 访问新增用户页,回显用户数据
    @GetMapping("/toAdd")
    public String toAdd(@RequestParam(required = false) String parentId, Model model) {
        try {
            // 获取所有用户列表作为父级选择项
            List<User> parentUsers = userService.findAll();
            model.addAttribute("parentUsers", parentUsers);
            // 把parentId放到Model里，前端JSP可以通过${parentId}拿到
            model.addAttribute("parentId", parentId);
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("errorMsg", "加载父级用户失败：" + e.getMessage());
        }
        return "user/user_add";
    }

    // todo 修改用户 - 接收前端表单参数
    @PostMapping("/edit")
    public String editUser(User user, Model model) {
        try {
            // 获取当前用户信息，用于账号唯一性验证（排除自身）
            User currentUser = userService.findById(user.getId());
            if (currentUser == null) {
                model.addAttribute("errorMsg", "修改失败：用户不存在");
                model.addAttribute("user", user);
                return "user/user_edit";
            }
            
            // 账号唯一性验证（如果修改了账号）
            if (!currentUser.getAccount().equals(user.getAccount()) && userService.checkAccount(user.getAccount())) {
                model.addAttribute("errorMsg", "修改失败：账号已存在");
                model.addAttribute("user", user);
                return "user/user_edit";
            }
            
            userService.editUser(user);
            return "redirect:/user/list";
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("errorMsg", "修改失败：" + e.getMessage());
            // 回显表单数据
            model.addAttribute("user", user);
            return "user/user_edit";
        }
    }
    // todo 访问编辑用户页，回显用户数据
    @GetMapping("/toEdit/{id}")
    public String toEdit(@PathVariable String id, Model model) {
        try {
            User user = userService.findById(id);
            // 获取所有用户列表作为父级选择项
            List<User> parentUsers = userService.findAll();
            model.addAttribute("user", user); // 把用户数据传到前端JSP，前端用${user.name}取值
            model.addAttribute("parentUsers", parentUsers);
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("errorMsg", "加载用户信息失败：" + e.getMessage());
        }
        return "user/user_edit";
    }



    // todo 统一返回格式：状态码+提示+数据-tool
    private Map<String, Object> result(Integer code, String msg, Object data) {
        Map<String, Object> map = new HashMap<>();
        map.put("code", code);
        map.put("msg", msg);
        map.put("data", data);
        return map;
    }
    // todo 单条删除
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable String id) {
        try {
            userService.deleteUser(id);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "redirect:/user/list";
    }

    // todo 批量删除
    @PostMapping("/batchDelete")
    public String batchDelete(@RequestParam String[] ids) {
        try {
            String idsStr = String.join(",", ids);
            userService.batchDelete(idsStr);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "redirect:/user/list";
    }

    // 多条件分页查询 - 核心传参示例
    @PostMapping("/pageList")
    @ResponseBody
    public Map<String, Object> pageList(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize,
            String account, String name, String sex) {
        try {
            PageResult<User> pageResult = userService.findPage(pageNum, pageSize, account, name, sex);
            Map<String, Object> pageData = new HashMap<>();
            pageData.put("list", pageResult.getRecords());
            pageData.put("pageNum", pageResult.getPageNum());
            pageData.put("pageSize", pageResult.getPageSize());
            pageData.put("totalCount",pageResult.getTotal());
            // 计算总页数（也可在PageResult中新增totalPage字段，这里两种方式都可）
            long totalPage = (pageResult.getTotal() + pageResult.getPageSize() - 1) / pageResult.getPageSize();
            pageData.put("totalPage", totalPage);

            return result(200, "查询成功", pageData);
        } catch (Exception e) {
            e.printStackTrace();
            return result(500, e.getMessage(), null);
        }
    }

    // 账号唯一性校验
    @RequestMapping("/checkAccount")
    @ResponseBody
    public Map<String, Object> checkAccount(String account) {
        boolean exists = userService.checkAccount(account);
        return result(200, "", !exists); // true=账号可用，false=账号已存在
    }
}
