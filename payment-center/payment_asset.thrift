namespace java io.github.kouleen.thrift.payment
namespace go payment
namespace py payment

include "../common/base_query.thrift"

// 支付资产
struct PaymentAssetRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: optional i64 walletId                            // 钱包id
    5: optional i64 userId                              // 用户Id
    6: optional i8 assetType                            // 资产类型
    7: optional i64 balance                             // 可用余额
    8: optional i64 frozenBalance                       // 冻结余额
    9: optional i64 version                             // 乐观锁版本

    90: string remark                                   // 备注
    91: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    92: optional i64 createdBy                          // 创建人
    93: optional i64 updatedBy                          // 修改人
    94: optional i64 createTime                         // 创建时间
    95: optional i64 updateTime                         // 修改时间

    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct PaymentAssetResponse {
    3: i64 id
    4: i64 walletId                                     // 钱包id
    5: i64 userId                                       // 用户Id
    6: optional i8 assetType                            // 资产类型
    7: i64 balance                                      // 可用余额
    8: i64 frozenBalance                                // 冻结余额
    9: i64 version                                      // 乐观锁版本

    90: string remark                                   // 备注
    91: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    92: i64 createdBy                                   // 创建人
    93: i64 updatedBy                                   // 修改人
    94: i64 createTime                                  // 创建时间
    95: i64 updateTime                                  // 修改时间
}

struct PaymentAssetPageResponse {
    1: required i64 total,
    2: list<PaymentAssetResponse> records
}