namespace java io.github.kouleen.thrift.guild
namespace go guild
namespace py guild

include "../common/base_query.thrift"

// 公会变更
struct GuildChangeRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: optional i64 memberId                            // 成员Id
    5: string changeType                                // 变更类型
    6: optional i8 beforeRole                           // 变更前角色
    7: optional i8 afterRole                            // 变更后角色
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: optional i64 createdBy                          // 创建人
    16: optional i64 updatedBy                          // 修改人
    17: optional i64 createTime                         // 创建时间
    18: optional i64 updateTime                         // 修改时间

    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct GuildChangeResponse {
    3: i64 id
    4: i64 memberId                                     // 成员Id
    5: string changeType                                // 变更类型
    6: optional i8 beforeRole                           // 变更前角色
    7: optional i8 afterRole                            // 变更后角色
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: i64 createdBy                                   // 创建人
    16: i64 updatedBy                                   // 修改人
    17: i64 createTime                                  // 创建时间
    18: i64 updateTime                                  // 修改时间
}

struct GuildChangePageResponse {
    1: required i64 total,
    2: list<GuildChangeResponse> records
}