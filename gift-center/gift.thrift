namespace java io.github.kouleen.thrift.gift
namespace go gift
namespace py gift

include "gift_header.thrift"
include "gift_effect.thrift"
include "gift_category.thrift"
include "gift_order.thrift"
include "gift_stock.thrift"

service GiftService {
    // 分页查询礼物列表
    gift_header.GiftHeaderPageResponse QueryGiftHeaderPage(1: gift_header.GiftHeaderRequest req)
    list<gift_header.GiftHeaderResponse> QueryGiftHeaderList(1: gift_header.GiftHeaderRequest req)
    gift_header.GiftHeaderResponse QueryGiftHeader(1: gift_header.GiftHeaderRequest req)
    // 创建礼物列表
    bool CreateGiftHeader(1: gift_header.GiftHeaderRequest req)
    // 提交礼物
    bool CommitGiftHeader(1: gift_header.GiftHeaderRequest req)
    // 修改礼物列表
    bool UpdateGiftHeader(1: gift_header.GiftHeaderRequest req)
    // 修改礼物状态
    bool UpdateGiftHeaderStatus(1: gift_header.GiftHeaderRequest req)
    // 删除礼物列表
    bool DeleteGiftHeader(1: gift_header.GiftHeaderRequest req)

    // 分页查询礼物分类列表
    gift_category.GiftCategoryPageResponse QueryGiftCategoryPage(1: gift_category.GiftCategoryRequest req)
    list<gift_category.GiftCategoryResponse> QueryGiftCategoryList(1: gift_category.GiftCategoryRequest req)
    gift_category.GiftCategoryResponse QueryGiftCategory(1: gift_category.GiftCategoryRequest req)
    // 创建礼物分类列表
    bool CreateGiftCategory(1: gift_category.GiftCategoryRequest req)
    // 修改礼物分类列表
    bool UpdateGiftCategory(1: gift_category.GiftCategoryRequest req)
    // 删除礼物分类列表
    bool DeleteGiftCategory(1: gift_category.GiftCategoryRequest req)

    // 分页查询礼物特效列表
    gift_effect.GiftEffectPageResponse QueryGiftEffectPage(1: gift_effect.GiftEffectRequest req)
    list<gift_effect.GiftEffectResponse> QueryGiftEffectList(1: gift_effect.GiftEffectRequest req)
    gift_effect.GiftEffectResponse QueryGiftEffect(1: gift_effect.GiftEffectRequest req)
    // 创建礼物特效
    bool CreateGiftEffect(1: gift_effect.GiftEffectRequest req)
    // 修改礼物特效
    bool UpdateGiftEffect(1: gift_effect.GiftEffectRequest req)
    // 删除礼物特效
    bool DeleteGiftEffect(1: gift_effect.GiftEffectRequest req)

    // 分页查询礼物订单列表
    gift_order.GiftOrderPageResponse QueryGiftOrderPage(1: gift_order.GiftOrderRequest req)
    list<gift_order.GiftOrderResponse> QueryGiftOrderList(1: gift_order.GiftOrderRequest req)
    gift_order.GiftOrderResponse QueryGiftOrder(1: gift_order.GiftOrderRequest req)
    // 创建礼物订单
    bool CreateGiftOrder(1: gift_order.GiftOrderRequest req)
    // 修改礼物订单
    bool UpdateGiftOrder(1: gift_order.GiftOrderRequest req)
    // 删除礼物订单
    bool DeleteGiftOrder(1: gift_order.GiftOrderRequest req)

    // 分页查询礼物库存列表
    gift_stock.GiftStockPageResponse QueryGiftStockPage(1: gift_stock.GiftStockRequest req)
    list<gift_stock.GiftStockResponse> QueryGiftStockList(1: gift_stock.GiftStockRequest req)
    gift_stock.GiftStockResponse QueryGiftStock(1: gift_stock.GiftStockRequest req)
    // 创建礼物库存
    bool CreateGiftStock(1: gift_stock.GiftStockRequest req)
    // 修改礼物库存
    bool UpdateGiftStock(1: gift_stock.GiftStockRequest req)
    //删除礼物库存
    bool DeleteGiftStock(1: gift_stock.GiftStockRequest req)
}