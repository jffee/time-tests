package com.yjq.programmer.service;

import com.yjq.programmer.dto.FriendDTO;
import com.yjq.programmer.dto.ResponseDTO;
import com.yjq.programmer.dto.UserDTO;

import java.util.List;

/**
 * @author 杨杨吖
 * @QQ 823208782
 * @WX yjqi12345678
 * @create 2022-03-14 11:45
 */
public interface IFriendService {

    // 发送好友申请
    ResponseDTO<Boolean> applyFriend(FriendDTO friendDTO);

    // 获取好友申请列表
    ResponseDTO<List<FriendDTO>> getApplyFriendList(UserDTO userDTO);

    // 同意好友申请
    ResponseDTO<Boolean> agreeApplyFriend(FriendDTO friendDTO);

    // 拒绝好友请求
    ResponseDTO<Boolean> refuseApplyFriend(FriendDTO friendDTO);

    // 根据用户id查询好友列表
    ResponseDTO<List<FriendDTO>> selectFriendListByUserId(UserDTO userDTO);

    // 删除好友操作
    ResponseDTO<Boolean> deleteFriend(FriendDTO friendDTO);
}
