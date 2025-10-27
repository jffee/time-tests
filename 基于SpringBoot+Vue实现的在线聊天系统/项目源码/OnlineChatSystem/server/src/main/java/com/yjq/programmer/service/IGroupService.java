package com.yjq.programmer.service;

import com.yjq.programmer.dto.ChatDTO;
import com.yjq.programmer.dto.GroupDTO;
import com.yjq.programmer.dto.ResponseDTO;

import java.util.List;

/**
 * @author 杨杨吖
 * @QQ 823208782
 * @WX yjqi12345678
 * @create 2022-03-30 14:44
 */
public interface IGroupService {

    // 创建群聊操作
    ResponseDTO<Boolean> createGroup(GroupDTO groupDTO);

    // 获取当前登录用户的群聊列表
    ResponseDTO<List<GroupDTO>> listGroupByToken(GroupDTO groupDTO);

    // 发起群聊会话操作
    ResponseDTO<ChatDTO> startGroupChat(GroupDTO groupDTO);

    // 根据id获取群聊信息
    ResponseDTO<GroupDTO> getGroupById(GroupDTO groupDTO);

    // 邀请用户加入群聊
    ResponseDTO<GroupDTO> inviteGroupUser(GroupDTO groupDTO);

    // 退出或解散群聊操作
    ResponseDTO<GroupDTO> exitGroup(GroupDTO groupDTO);

    // 更新群聊信息
    ResponseDTO<GroupDTO> save(GroupDTO groupDTO);

}
