namespace java io.github.kouleen.thrift.guild
namespace go guild
namespace py guild

include "../common/base_query.thrift"

// 公会
struct GuildHeaderRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: optional i64 guildNumber                         // 公会编号
    5: string guildName                                 // 公会名称
    6: string guildLogo                                 // 公会logo
    7: optional i8 guildType                            // 公会类型：1官方公会 2普通公会  3合作公会
    8: string slogan                                    // 公会宣言
    9: string guildIntro                                // 公会简介
    10: optional i8 status                              // 状态
    11: string flowNo                                   // 流程单号
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: optional i64 createdBy                          // 创建人
    16: optional i64 updatedBy                          // 修改人
    17: optional i64 createTime                         // 创建时间
    18: optional i64 updateTime                         // 修改时间

    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct GuildHeaderResponse {
    3: i64 id
    4: i64 guildNumber                                  // 公会编号
    5: string guildName                                 // 公会名称
    6: string guildLogo                                 // 公会logo
    7: optional i8 guildType                            // 公会类型：1官方公会 2普通公会  3合作公会
    8: string slogan                                    // 公会宣言
    9: string guildIntro                                // 公会简介
    10: optional i8 status                              // 状态
    11: string flowNo                                   // 流程单号
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: i64 createdBy                                   // 创建人
    16: i64 updatedBy                                   // 修改人
    17: i64 createTime                                  // 创建时间
    18: i64 updateTime                                  // 修改时间
}

struct GuildHeaderPageResponse {
    1: required i64 total,
    2: list<GuildHeaderResponse> records
}