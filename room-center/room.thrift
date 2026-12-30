namespace java io.github.kouleen.thrift.room
namespace go room
namespace py room

include "room_user.thrift"
include "room_header.thrift"

service RoomService {
    /******************************************************房间操作*************************************************************/
    // 分页查询房间信息
    room_header.RoomHeaderPageResponse QueryRoomHeaderPage(1: room_header.RoomHeaderRequest req)
    // 查询房间信息
    list<room_header.RoomHeaderResponse> QueryRoomHeaderList(1: room_header.RoomHeaderRequest req)
    room_header.RoomHeaderResponse QueryRoomHeader(1: room_header.RoomHeaderRequest req)
    // 创建房间
    bool CreateRoomHeader(1: room_header.RoomHeaderRequest req)
    // 提交房间
    bool CommitRoomHeader(1: room_header.RoomHeaderRequest req)
    // 修改房间
    bool UpdateRoomHeader(1: room_header.RoomHeaderRequest req)
    // 修改房间开播状态
    bool UpdateRoomHeaderStatus(1: room_header.RoomHeaderRequest req)
    // 删除房间
    bool DeleteRoomHeader(1: room_header.RoomHeaderRequest req)
    /******************************************************房间操作*************************************************************/

    // 分页查询房间成员列表
    room_user.RoomUserPageResponse QueryRoomUserPage(1: room_user.RoomUserRequest req)
    list<room_user.RoomUserResponse> QueryRoomUserList(1: room_user.RoomUserRequest req)
    room_user.RoomUserResponse QueryRoomUser(1: room_user.RoomUserRequest req)
    // 创建房间成员
    bool CreateRoomUser(1: room_user.RoomUserRequest req)
    // 修改房间成员
    bool UpdateRoomUser(1: room_user.RoomUserRequest req)
    // 删除房间成员
    bool DeleteRoomUser(1: room_user.RoomUserRequest req)
}