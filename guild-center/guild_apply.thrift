namespace java io.github.kouleen.thrift.guild
namespace go guild
namespace py guild

include "../common/base_query.thrift"

// 公会成员申请
struct GuildApplyRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: string applyNo                                   // 申请单号
    5: optional i64 guildId                             // 公会ID
    6: optional i64 userId                              // 用户ID
    7: optional i8 applyType                            // 加入类型
    9: optional i8 status                               // 审核状态
    10: string flowNo                                   // 流程单号
    11: optional i8 workflowStatus                      // 流程状态
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: optional i64 createdBy                          // 创建人
    16: optional i64 updatedBy                          // 修改人
    17: optional i64 createTime                         // 创建时间
    18: optional i64 updateTime                         // 修改时间

    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct GuildApplyResponse {
    3: i64 id
    4: string applyNo                                   // 申请单号
    5: i64 guildId                                      // 公会ID
    6: i64 userId                                       // 用户ID
    7: optional i8 applyType                            // 加入类型
    8: optional i8 status                               // 审核状态
    10: string flowNo                                   // 流程单号
    11: optional i8 workflowStatus                      // 流程状态
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: i64 createdBy                                   // 创建人
    16: i64 updatedBy                                   // 修改人
    17: i64 createTime                                  // 创建时间
    18: i64 updateTime                                  // 修改时间
}

struct GuildApplyPageResponse {
    1: required i64 total,
    2: list<GuildApplyResponse> records
}