package com.yjq.programmer.service;

import com.yjq.programmer.dto.ResponseDTO;
import com.yjq.programmer.dto.UserDTO;

/**
 * @author 杨杨吖
 * @QQ 823208782
 * @WX yjqi12345678
 * @create 2022-03-12 18:20
 */
public interface IUserService {

    // 前台登录操作
    ResponseDTO<UserDTO> webLogin(UserDTO userDTO);

    // 检查用户是否登录
    ResponseDTO<UserDTO> checkLogin(UserDTO userDTO);

    // 根据用户id获取用户信息
    ResponseDTO<UserDTO> selectUserById(UserDTO userDTO);

    // 获取当前登录用户
    ResponseDTO<UserDTO> getLoginUser(String token);

    // 退出登录操作
    ResponseDTO<Boolean> logout(UserDTO userDTO);

    // 用户注册操作
    ResponseDTO<Boolean> register(UserDTO userDTO);

    // 更新个人信息操作
    ResponseDTO<Boolean> save(UserDTO userDTO);

    // 注销账号操作
    ResponseDTO<Boolean> cancelUser(UserDTO userDTO);
}
