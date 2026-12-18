namespace java io.github.kouleen.thrift.guild
namespace go guild
namespace py guild

include "../common/base_query.thrift"

// 公会成员
struct GuildMemberRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: optional i64 guildId                             // 公会ID
    5: optional i64 userId                              // 用户ID
    6: optional i8 role                                 // 角色 1成员 2管理 3副会长 4会长
    7: optional i8 status                               // 状态 0离开 1正常
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: optional i64 createdBy                          // 创建人
    16: optional i64 updatedBy                          // 修改人
    17: optional i64 createTime                         // 创建时间
    18: optional i64 updateTime                         // 修改时间

    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct GuildMemberResponse {
    3: i64 id
    4: i64 guildId                                      // 公会ID
    5: i64 userId                                       // 用户ID
    6: optional i8 role                                 // 角色 1成员 2管理 3副会长 4会长
    7: optional i8 status                               // 状态 0离开 1正常
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: i64 createdBy                                   // 创建人
    16: i64 updatedBy                                   // 修改人
    17: i64 createTime                                  // 创建时间
    18: i64 updateTime                                  // 修改时间
}

struct GuildMemberPageResponse {
    1: required i64 total,
    2: list<GuildMemberResponse> records
}