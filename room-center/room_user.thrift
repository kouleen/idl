namespace java io.github.kouleen.thrift.room
namespace go room
namespace py room

include "../common/base_query.thrift"

struct RoomUserRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: optional i64 roomId                              // 房间ID
    5: optional i64 userId                              // 用户ID
    6: optional i8 userType                             // 用户类型
    12: string remark                                   // 备注
    13: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    14: optional i64 createdBy                          // 创建人
    15: optional i64 updatedBy                          // 修改人
    16: optional i64 createTime                         // 创建时间
    17: optional i64 updateTime                         // 修改时间

    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct RoomUserResponse {
    3: i64 id
    4: i64 roomId                                       // 房间ID
    5: i64 userId                                       // 用户ID
    6: optional i8 userType                             // 用户类型
    12: string remark                                   // 备注
    13: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    14: optional i64 createdBy                          // 创建人
    15: optional i64 updatedBy                          // 修改人
    16: optional i64 createTime                         // 创建时间
    17: optional i64 updateTime                         // 修改时间
}

struct RoomUserPageResponse {
    1: required i64 total,
    2: list<RoomUserResponse> records
}