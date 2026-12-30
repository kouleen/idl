namespace java io.github.kouleen.thrift.user
namespace go user
namespace py user

include "../common/base_query.thrift"

struct UserRealAuthRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: optional i64 userId                                  // 用户ID
    5: string idCard                                        // 身份证号
    6: string realName                                      // 真实姓名
    7: optional i8 gender                                   // 性别
    8: string birthday                                      // 生日
    9: string address                                       // 身份证地址
    10: string verifyUrl                                    // 手持身份证照或视频
    11: string frontUrl                                     // 身份证人像面
    12: string backUrl                                      // 身份证国徽面
    13: optional i8 status                                  // 状态 0 停用 1启用
    41: string remark                                       // 备注
    42: optional i8 isDelete                                // 是否删除 0 未删除 1 已删除
    43: optional i64 createdBy                              // 创建人
    44: optional i64 updatedBy                              // 修改人
    45: optional i64 createTime                             // 创建事件
    46: optional i64 updateTime                             // 修改时间

    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct UserRealAuthResponse {
    3: i64 id
    4: i64 userId                                           // 用户ID
    5: string idCard                                        // 身份证号
    6: string realName                                      // 真实姓名
    7: optional i8 gender                                   // 性别
    8: string birthday                                      // 生日
    9: string address                                       // 身份证地址
    10: string verifyUrl                                    // 手持身份证照或视频
    11: string frontUrl                                     // 身份证人像面
    12: string backUrl                                      // 身份证国徽面
    13: optional i8 status                                  // 状态 0 停用 1启用
    41: string remark                                       // 备注
    42: optional i8 isDelete                                // 是否删除 0 未删除 1 已删除
    43: i64 createdBy                                       // 创建人
    44: i64 updatedBy                                       // 修改人
    45: i64 createTime                                      // 创建事件
    46: i64 updateTime                                      // 修改时间
}

struct UserRealAuthPageResponse {
    1: required i64 total,
    2: list<UserRealAuthResponse> records
}