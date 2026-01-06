package org.test.demo.user.vo;
import lombok.Data;
import org.springframework.data.domain.Page;

import java.util.List;

/**
 * 通用分页结果返回类
 * 替换SpringDataJPA的Page，更贴合业务返回格式
 */
@Data
public class PageResult<T> {
    // 当前页码
    private Integer pageNum;
    // 每页条数
    private Integer pageSize;
    // 总条数
    private Long total;
    // 总页数（新增：关键属性，解决适配问题）
    private Integer totalPage;
    // 分页数据（树形结构的用户列表）
    private List<T> records;

    // 快速构建分页结果：把JPA的Page转换为业务的PageResult
    public static <T> PageResult<T> build(Page<T> page) {
        PageResult<T> result = new PageResult<>();
        result.setPageNum(page.getNumber() + 1); // JPA页码从0→业务页码从1
        result.setPageSize(page.getSize());
        result.setTotal(page.getTotalElements());
        result.setRecords(page.getContent());

        // 新增：自动计算总页数（核心修正，适配业务逻辑）
        // 计算公式：总页数 = (总条数 + 每页条数 - 1) / 每页条数（向上取整）
        long totalCount = page.getTotalElements();
        int pageSize = page.getSize();
        int totalPage = (int) ((totalCount + pageSize - 1) / pageSize);
        result.setTotalPage(totalPage);

        return result;
    }
}