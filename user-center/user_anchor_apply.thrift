namespace java io.github.kouleen.thrift.user
namespace go user
namespace py user

include "../common/base_query.thrift"

struct UserAnchorApplyRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: string applyNo                                   // 申请单号
    5: optional i64 userId                              // 用户ID
    6: string stageName                                 // 主播艺名
    7: optional i8 gender                               // 主播性别
    8: string avatar                                    // 主播头像
    9: optional i8 status                               // 状态
    10: string introduction                             // 主播简介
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

struct UserAnchorApplyResponse {
    3: i64 id
    4: string applyNo                                   // 申请单号
    5: i64 userId                                       // 用户ID
    6: string stageName                                 // 主播艺名
    7: optional i8 gender                               // 主播性别
    8: string avatar                                    // 主播头像
    9: optional i8 status                               // 状态
    10: string introduction                             // 主播简介
    11: string flowNo                                   // 流程单号
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: i64 createdBy                                   // 创建人
    16: i64 updatedBy                                   // 修改人
    17: i64 createTime                                  // 创建时间
    18: i64 updateTime                                  // 修改时间
}

struct UserAnchorApplyPageResponse {
    1: required i64 total,
    2: list<UserAnchorApplyResponse> records
}