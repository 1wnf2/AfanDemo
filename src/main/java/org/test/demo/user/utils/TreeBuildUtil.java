package org.test.demo.user.utils;

import org.test.demo.user.model.User;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 树形结构通用组装工具类
 * 所有父子层级结构（部门、用户、菜单）通用，无限层级递归组装
 * 适配：主键是String/UUID、父ID是Long类型的业务场景（你的用户表就是这个场景）
 */
public class TreeBuildUtil {

    /**
     * 核心方法：平级列表 → 树形结构列表
     * @param list 平级的所有数据列表
     * @param rootParentId 顶级节点的父ID（你的业务里顶级用户parentId=0）
     * @return 组装好的树形结构列表
     */
    public static <T extends TreeNode<T>> List<T> buildTree(List<T> list, String rootParentId) {
        // todo 1.判空逻辑
        if (list == null || list.isEmpty()) {
            return new ArrayList<>();
        }
        // todo 筛选出所有顶级节点（父ID=根节点ID）
        List<T> rootNodes = list.stream()
                .filter(node -> node.getParentId()!=null&&rootParentId.equals(node.getParentId()))
                .collect(Collectors.toList());

        // todo 递归为每个顶级节点组装子节点
        for (T rootNode : rootNodes) {
            List<T> children = buildChildren(rootNode, list);
            rootNode.setChildren(children);
        }
        return rootNodes;
    }

    /**
     * 递归组装子节点 核心私有方法
     */
    private static <T extends TreeNode<T>> List<T> buildChildren(T parentNode, List<T> list) {
        // todo 判空逻辑
        if (list == null || list.isEmpty()) {
            return new ArrayList<>();
        }
        // 直接使用String类型的ID进行比较
        String parentNodeId = parentNode.getId();
        List<T> childNodes = list.stream()
                .filter(node -> node.getParentId() != null && parentNodeId.equals(node.getParentId()))
                .collect(Collectors.toList());
        
        // todo 递归：为每个子节点继续组装它的子节点，无限层级
        for (T childNode : childNodes) {
            childNode.setChildren(buildChildren(childNode, list));
        }
        return childNodes;
    }

    /**
     * 树形结构的通用父接口【适配你的业务】
     * 主键ID：String (UUID)  父ID：String  完美匹配你的用户表
     * 所有需要做树形的实体类，都实现这个接口即可
     */
    public interface TreeNode<T> {
        String getId();          // 获取主键ID (String类型，你的User主键是UUID)
        String getParentId();      // 获取父ID (String类型，你的parent_id是varchar)
        List<T> getChildren();   // 获取子节点集合

        void setChildren(List<T> children);
    }
}