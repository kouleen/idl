namespace java io.github.kouleen.thrift.payment
namespace go payment
namespace py payment

include "../common/base_query.thrift"

struct PaymentWalletRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: optional i64 userId                              // 用户id
    5: optional i8 status                               // 0禁用 1正常

    90: string remark                                   // 备注
    91: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    92: optional i64 createdBy                          // 创建人
    93: optional i64 updatedBy                          // 修改人
    94: optional i64 createTime                         // 创建时间
    95: optional i64 updateTime                         // 修改时间


    253: list<i64> userIdList
    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct PaymentWalletResponse {
    1: i64 id
    2: i64 userId                                       // 用户id
    3: optional i8 status                               // 0禁用 1正常
    90: string remark                                   // 备注
    91: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    92: i64 createdBy                                   // 创建人
    93: i64 updatedBy                                   // 修改人
    94: i64 createTime                                  // 创建时间
    95: i64 updateTime                                  // 修改时间
}

struct PaymentWalletPageResponse {
    1: required i64 total,
    2: list<PaymentWalletResponse> records
}