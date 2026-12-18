namespace java io.github.kouleen.thrift.gift
namespace go gift
namespace py gift

include "../common/base_query.thrift"

struct GiftCategoryRequest {
    1: optional i64 current
    2: optional i64 size
    3: optional i64 id
    4: string categoryName                              // 分类名称
    5: optional i64 parentId                            // 父分类id，0表示一级分类
    6: optional i32 sort                                // 排序，越小越靠前
    7: optional i8 status                               // 0禁用 1启用
    12: string remark                                   // 备注
    13: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    14: optional i64 createdBy                          // 创建人
    15: optional i64 updatedBy                          // 修改人
    16: optional i64 createTime                         // 创建时间
    17: optional i64 updateTime                         // 修改时间

    254: list<i64> idList
    255: optional base_query.BaseQueryRequest params
}

struct GiftCategoryResponse {
    3: i64 id
    4: string categoryName                              // 分类名称
    5: i64 parentId                                     // 父分类id，0表示一级分类
    6: optional i32 sort                                // 排序，越小越靠前
    7: optional i8 status                               // 0禁用 1启用
    12: string remark                                   // 备注
    13: optional i8 isDelete                            // 删除标识 1：删除 0：未删除
    14: i64 createdBy                                   // 创建人
    15: i64 updatedBy                                   // 修改人
    16: i64 createTime                                  // 创建时间
    17: i64 updateTime                                  // 修改时间
}

struct GiftCategoryPageResponse {
    1: required i64 total,
    2: list<GiftCategoryResponse> records
}
