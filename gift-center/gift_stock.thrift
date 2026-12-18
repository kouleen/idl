namespace java io.github.kouleen.thrift.gift
namespace go gift
namespace py gift

include "../common/base_query.thrift"

struct GiftStockRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: optional i64 giftId                              // 礼物id
    5: optional i8 unlimited                            // 是否不限量：0否 1是
    6: optional i64 totalStock                          // 总库存
    7: optional i64 remainStock                         // 剩余库存
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: optional i64 createdBy                          // 创建人
    16: optional i64 updatedBy                          // 修改人
    17: optional i64 createTime                         // 创建时间
    18: optional i64 updateTime                         // 修改时间

    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct GiftStockResponse {
    3: i64 id
    4: i64 giftId                                       // 礼物id
    5: optional i8 unlimited                            // 是否不限量：0否 1是
    6: i64 totalStock                                   // 总库存
    7: i64 remainStock                                  // 剩余库存
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: i64 createdBy                                   // 创建人
    16: i64 updatedBy                                   // 修改人
    17: i64 createTime                                  // 创建时间
    18: i64 updateTime                                  // 修改时间
}

struct GiftStockPageResponse {
    1: required i64 total,
    2: list<GiftStockResponse> records
}