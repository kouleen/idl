namespace java io.github.kouleen.thrift.gift
namespace go gift
namespace py gift

include "../common/base_query.thrift"

struct GiftOrderRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: string orderNo                                   // 订单号
    5: optional i64 giftId                              // 礼物id
    6: string giftName                                  // 礼物名称快照
    7: optional i64 giftPrice                           // 单价快照
    8: optional i64 senderId                            // 送礼人id
    9: optional i64 receiverId                          // 收礼人id
    10: optional i64 roomId                             // 房间id
    11: optional i32 quantity                           // 礼物数量
    12: optional i64 totalPrice                         // 订单总金额
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: optional i64 createdBy                          // 创建人
    16: optional i64 updatedBy                          // 修改人
    17: optional i64 createTime                         // 创建时间
    18: optional i64 updateTime                         // 修改时间

    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct GiftOrderResponse {
    3: i64 id
    4: string orderNo                                   // 订单号
    5: i64 giftId                                       // 礼物id
    6: string giftName                                  // 礼物名称快照
    7: i64 giftPrice                                    // 单价快照
    8: i64 senderId                                     // 送礼人id
    9: i64 receiverId                                   // 收礼人id
    10: i64 roomId                                      // 房间id
    11: optional i32 quantity                           // 礼物数量
    12: i64 totalPrice                                  // 订单总金额
    13: string remark                                   // 备注
    14: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    15: i64 createdBy                                   // 创建人
    16: i64 updatedBy                                   // 修改人
    17: i64 createTime                                  // 创建时间
    18: i64 updateTime                                  // 修改时间
}

struct GiftOrderPageResponse {
    1: required i64 total,
    2: list<GiftOrderResponse> records
}