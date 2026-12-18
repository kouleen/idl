namespace java io.github.kouleen.thrift.payment
namespace go payment
namespace py payment

include "../common/base_query.thrift"

struct PaymentTransactionRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: optional i64 walletId                            // 钱包Id
    5: optional i64 assetId                             // 资产id
    6: optional i64 userId                              // 用户id
    7: string bizType                                   // 业务类型
    8: string sourceNo                                  // 来源单号
    9: optional i8 direction                            // 1收入 2支出
    10: optional i64 balance                            // 变动余额
    11: optional i64 balanceBefore                      // 变动前余额
    12: optional i64 balanceAfter                       // 变动后余额

    90: string remark                                   // 备注
    91: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    92: optional i64 createdBy                          // 创建人
    93: optional i64 updatedBy                          // 修改人
    94: optional i64 createTime                         // 创建时间
    95: optional i64 updateTime                         // 修改时间

    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct PaymentTransactionResponse {
    3: i64 id
    4: i64 walletId                                     // 钱包Id
    5: i64 assetId                                      // 资产id
    6: i64 userId                                       // 用户id
    7: string bizType                                   // 业务类型
    8: string sourceNo                                  // 来源单号
    9: optional i8 direction                            // 1收入 2支出
    10: i64 balance                                     // 变动余额
    11: i64 balanceBefore                               // 变动前余额
    12: i64 balanceAfter                                // 变动后余额

    90: string remark                                   // 备注
    91: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    92: i64 createdBy                                   // 创建人
    93: i64 updatedBy                                   // 修改人
    94: i64 createTime                                  // 创建时间
    95: i64 updateTime                                  // 修改时间
}

struct PaymentTransactionPageResponse {
    1: required i64 total,
    2: list<PaymentTransactionResponse> records
}