namespace java io.github.kouleen.thrift.user
namespace go user
namespace py user

include "user_login.thrift"
include "user_header.thrift"
include "user_register.thrift"
include "user_position.thrift"
include "user_identity.thrift"
include "user_anchor.thrift"
include "user_real_auth.thrift"
include "user_anchor_apply.thrift"

service UserService {
    // 发送图形验证码
    user_login.CaptchaResponse Captcha(1: user_login.LoginRequest req)
    // 发送手机号验证码
    user_login.SendPhoneResponse SmsCode(1: user_login.SendPhoneRequest req)
    // 用户登录
    user_login.LoginResponse Login(1: user_login.LoginRequest req)
    // 用户注册
    user_login.LoginResponse Register(1: user_register.RegisterRequest req)
    // 重置密码
    bool ResetPwd(1: user_login.LoginRequest req)
    // 退出登录
    bool Logout(1: user_login.LoginRequest req)
    // 查询个人信息
    user_header.UserHeaderResponse QueryUserProfile(1: user_header.UserHeaderRequest req)
    // 修改个人信息
    bool UpdateUserProfile(1: user_header.UserHeaderRequest req)
    // 修改个人头像
    bool UpdateUserAvatar(1: user_header.UserHeaderRequest req)
    // 修改个人密码
    bool UpdateUserPassword(1: user_login.UpdateUserPwd req)
    // 分页查询用户信息
    user_header.UserHeaderPageResponse QueryUserHeaderPage(1: user_header.UserHeaderRequest req)
    // 查询用户信息
    list<user_header.UserHeaderResponse> QueryUserHeaderList(1: user_header.UserHeaderRequest req)
    // 查询登录用户信息
    user_header.UserHeaderResponse QueryUserHeaderInfo(1: user_header.UserHeaderRequest req)
    // 修改用户状态
    bool UpdateUserHeaderStatus(1: user_header.UserHeaderRequest req)
    // 删除用户/注销用户
    bool DeleteUserHeader(1: user_header.UserHeaderRequest req)

    // 分页查询用户位置信息
    user_position.UserPositionPageResponse QueryUserPositionPage(1: user_position.UserPositionRequest req)
    // 查询用户位置信息
    list<user_position.UserPositionResponse> QueryUserPositionList(1: user_position.UserPositionRequest req)
    user_position.UserPositionResponse QueryUserPosition(1: user_position.UserPositionRequest req)
    // 创建用户位置
    bool SaveUserPosition(1: user_position.UserPositionRequest req)
    // 修改用户位置
    bool UpdateUserPosition(1: user_position.UserPositionRequest req)
    // 删除用户位置
    bool DeleteUserPosition(1: user_position.UserPositionRequest req)

    // 分页查询用户证件信息
    user_identity.UserIdentityPageResponse QueryUserIdentityPage(1: user_identity.UserIdentityRequest req)
    // 查询用户证件信息
    list<user_identity.UserIdentityResponse> QueryUserIdentityList(1: user_identity.UserIdentityRequest req)
    user_identity.UserIdentityResponse QueryUserIdentity(1: user_identity.UserIdentityRequest req)
    // 创建用户证件信息
    bool SaveUserIdentity(1: user_identity.UserIdentityRequest req)
    // 修改用户证件信息
    bool UpdateUserIdentity(1: user_identity.UserIdentityRequest req)
    // 删除用户证件信息
    bool DeleteUserIdentity(1: user_identity.UserIdentityRequest req)

    // 分页查询用户实名信息列表
    user_real_auth.UserRealAuthPageResponse QueryUserRealAuthPage(1: user_real_auth.UserRealAuthRequest req)
    list<user_real_auth.UserRealAuthResponse> QueryUserRealAuthList(1: user_real_auth.UserRealAuthRequest req)
    user_real_auth.UserRealAuthResponse QueryUserRealAuth(1: user_real_auth.UserRealAuthRequest req)
    // 创建用户实名信息
    bool CreateUserRealAuth(1: user_real_auth.UserRealAuthRequest req)
    // 修改用户实名信息
    bool UpdateUserRealAuth(1: user_real_auth.UserRealAuthRequest req)
    // 删除用户实名信息
    bool DeleteUserRealAuth(1: user_real_auth.UserRealAuthRequest req)

    // 分页查询主播列表
    user_anchor.UserAnchorPageResponse QueryUserAnchorPage(1: user_anchor.UserAnchorRequest req)
    list<user_anchor.UserAnchorResponse> QueryUserAnchorList(1: user_anchor.UserAnchorRequest req)
    user_anchor.UserAnchorResponse QueryUserAnchor(1: user_anchor.UserAnchorRequest req)
    // 创建主播信息
    bool CreateUserAnchor(1: user_anchor.UserAnchorRequest req)
    // 修改主播信息
    bool UpdateUserAnchor(1: user_anchor.UserAnchorRequest req)
    // 删除主播信息
    bool DeleteUserAnchor(1: user_anchor.UserAnchorRequest req)

    // 分页查询主播申请列表
    user_anchor_apply.UserAnchorApplyPageResponse QueryUserAnchorApplyPage(1: user_anchor_apply.UserAnchorApplyRequest req)
    list<user_anchor_apply.UserAnchorApplyResponse> QueryUserAnchorApplyList(1: user_anchor_apply.UserAnchorApplyRequest req)
    user_anchor_apply.UserAnchorApplyResponse QueryUserAnchorApply(1: user_anchor_apply.UserAnchorApplyRequest req)
    // 创建主播申请信息
    bool CreateUserAnchorApply(1: user_anchor_apply.UserAnchorApplyRequest req)
    // 修改主播申请信息
    bool UpdateUserAnchorApply(1: user_anchor_apply.UserAnchorApplyRequest req)
    // 提交主播申请信息
    bool CommitUserAnchorApply(1: user_anchor_apply.UserAnchorApplyRequest req)
    // 删除主播申请信息
    bool DeleteUserAnchorApply(1: user_anchor_apply.UserAnchorApplyRequest req)

}