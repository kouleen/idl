namespace java io.github.kouleen.thrift.payment
namespace go payment
namespace py payment

include "payment_wallet.thrift"
include "payment_asset.thrift"
include "payment_transaction.thrift"
include "payment_recharge.thrift"
include "payment_recharge_source.thrift"

service PaymentService {
    // 分页查询支付钱包列表
    payment_wallet.PaymentWalletPageResponse QueryPaymentWalletPage(1: payment_wallet.PaymentWalletRequest req)
    list<payment_wallet.PaymentWalletResponse> QueryPaymentWalletList(1: payment_wallet.PaymentWalletRequest req)
    payment_wallet.PaymentWalletResponse QueryPaymentWallet(1: payment_wallet.PaymentWalletRequest req)
    // 创建支付钱包
    bool CreatePaymentWallet(1: payment_wallet.PaymentWalletRequest req)
    // 修改支付钱包
    bool UpdatePaymentWallet(1: payment_wallet.PaymentWalletRequest req)
    // 删除支付钱包
    bool DeletePaymentWallet(1: payment_wallet.PaymentWalletRequest req)

    // 分页查询支付资产列表
    payment_asset.PaymentAssetPageResponse QueryPaymentAssetPage(1: payment_asset.PaymentAssetRequest req)
    list<payment_asset.PaymentAssetResponse> QueryPaymentAssetList(1: payment_asset.PaymentAssetRequest req)
    payment_asset.PaymentAssetResponse QueryPaymentAsset(1: payment_asset.PaymentAssetRequest req)
    // 创建支付资产
    bool CreatePaymentAsset(1: payment_asset.PaymentAssetRequest req)
    // 修改支付资产
    bool UpdatePaymentAsset(1: payment_asset.PaymentAssetRequest req)
    // 删除支付资产
    bool DeletePaymentAsset(1: payment_asset.PaymentAssetRequest req)

    // 分页查询支付流水列表
    payment_transaction.PaymentTransactionPageResponse QueryPaymentTransactionPage(1: payment_transaction.PaymentTransactionRequest req)
    list<payment_transaction.PaymentTransactionResponse> QueryPaymentTransactionList(1: payment_transaction.PaymentTransactionRequest req)
    payment_transaction.PaymentTransactionResponse QueryPaymentTransaction(1: payment_transaction.PaymentTransactionRequest req)
    // 创建支付流水
    bool CreatePaymentTransaction(1: payment_transaction.PaymentTransactionRequest req)
    // 修改支付流水
    bool UpdatePaymentTransaction(1: payment_transaction.PaymentTransactionRequest req)
    // 删除支付流水
    bool DeletePaymentTransaction(1: payment_transaction.PaymentTransactionRequest req)

    // 分页查询充值订单列表
    payment_recharge.PaymentRechargePageResponse QueryPaymentRechargePage(1: payment_recharge.PaymentRechargeRequest req)
    payment_recharge.PaymentRechargeResponse QueryPaymentRecharge(1: payment_recharge.PaymentRechargeRequest req)
    // 创建充值订单
    payment_recharge.PaymentRechargeResponse SyncPaymentRecharge(1: payment_recharge.PaymentRechargeRequest req)

    // 创建充值订单
    bool CreatePaymentRecharge(1: payment_recharge.PaymentRechargeRequest req)
    // 修改充值订单
    bool UpdatePaymentRecharge(1: payment_recharge.PaymentRechargeRequest req)
    // 提交充值订单
    bool CommitPaymentRecharge(1: payment_recharge.PaymentRechargeRequest req)
    // 关闭充值订单
    bool ClosePaymentRecharge(1: payment_recharge.PaymentRechargeRequest req)
}