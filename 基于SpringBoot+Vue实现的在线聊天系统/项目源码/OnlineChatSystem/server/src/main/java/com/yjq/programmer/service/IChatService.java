package com.yjq.programmer.service;

import com.yjq.programmer.dto.ChatDTO;
import com.yjq.programmer.dto.ResponseDTO;
import com.yjq.programmer.dto.UserDTO;

import java.util.List;

/**
 * @author 杨杨吖
 * @QQ 823208782
 * @WX yjqi12345678
 * @create 2022-03-22 10:46
 */
public interface IChatService {

    // 发起新会话
    ResponseDTO<String> startNewChat(ChatDTO chatDTO);

    // 获取当前登录用户的会话信息
    ResponseDTO<List<ChatDTO>> getChatList(UserDTO userDTO);

    // 标记会话为已读
    ResponseDTO<Boolean> markChatRead(ChatDTO chatDTO);

    // 删除会话信息
    ResponseDTO<Boolean> deleteChat(ChatDTO chatDTO);

    // 隐藏会话信息
    ResponseDTO<Boolean> hideChat(ChatDTO chatDTO);

}
