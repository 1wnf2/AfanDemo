需求描述：
1.在本项目框架下，构建一个树形结构数据对象User。
包括增删改查，User对象应至少包含账号、密码、姓名、性别、生日、身份证号等信息。新增修改时应做必要的前端校验。
账号：必填，长度3~20位，只允许字母数字下划线，唯一
密码：必填，长度8到16位，只允许字母数字下划线
姓名：必填
性别：只能选择男女
生日：非必填，有效的日期格式
身份证：非必填
2.查询包括按重要属性筛选功能。至少包括账号、姓名、性别三项查询项。支持账号或姓名模糊查询。
3.查询需按创建时间逆序排序，最近创建者排名靠前
4.查询需要实现分页功能
5.可批量删除用户。所有删除操作前必须有提示确认框。
6.密码需密文存储，加密方式采用sha1加密。禁止明文显示。


规范：
1.必须遵循阿里巴巴JAVA开发手册(嵩山版)
2.前端页面jsp文件统一放在/src/main/webapp/WEB-INF/views/main目录
3.前端显示要求使用系统提供的bootstrap框架。
4.前端校验要求使用jquery-validation框架。
5.java代码组织规范：
    A.model要求继承自AbstractEntity，dao要求继承自BaseDao，service要求接口与实现分开，分别继承BaseService和AbstractBaseServiceImpl
    B.controller要放在org.test.demo.user.web包
    C.持久化操作应遵循JPA规范

    
参考：
阿里巴巴JAVA开发手册（嵩山版）：https://edu.aliyun.com/certification/cldt02
bootstrap参考：https://www.runoob.com/bootstrap5/bootstrap5-tutorial.html
jquery-validate参考：https://www.runoob.com/jquery/jquery-plugin-validate.html
jpa参考：https://www.jianshu.com/p/7b713ecc123a
