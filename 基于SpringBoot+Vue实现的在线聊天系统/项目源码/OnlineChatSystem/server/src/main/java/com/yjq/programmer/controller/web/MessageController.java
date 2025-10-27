package com.yjq.programmer.controller.web;

import com.yjq.programmer.dto.ChatDTO;
import com.yjq.programmer.dto.MessageDTO;
import com.yjq.programmer.dto.ResponseDTO;
import com.yjq.programmer.service.IMessageService;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import java.util.List;

/**
 * @author 杨杨吖
 * @QQ 823208782
 * @WX yjqi12345678
 * @create 2022-03-23 12:48
 */
@RestController("WebMessageController")
@RequestMapping("/web/message")
public class MessageController {

    @Resource
    private IMessageService messageService;

    /**
     * 发送消息
     * @param messageDTO
     * @return
     */
    @PostMapping("/send")
    public ResponseDTO<Boolean> sendMessage(@RequestBody MessageDTO messageDTO){
        return messageService.sendMessage(messageDTO);
    }

    /**
     * 获取聊天记录
     * @param chatDTO
     * @return
     */
    @PostMapping("/get")
    public ResponseDTO<List<MessageDTO>> getMessageList(@RequestBody ChatDTO chatDTO){
        return messageService.getMessageList(chatDTO);
    }
}
