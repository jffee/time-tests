package com.yjq.programmer.service;

import com.yjq.programmer.dto.ChatDTO;
import com.yjq.programmer.dto.MessageDTO;
import com.yjq.programmer.dto.ResponseDTO;

import java.util.List;

/**
 * @author 杨杨吖
 * @QQ 823208782
 * @WX yjqi12345678
 * @create 2022-03-23 12:49
 */
public interface IMessageService {

    // 发送消息
    ResponseDTO<Boolean> sendMessage(MessageDTO messageDTO);

    // 获取聊天记录
    ResponseDTO<List<MessageDTO>> getMessageList(ChatDTO chatDTO);

}
