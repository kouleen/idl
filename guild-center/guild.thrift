namespace java io.github.kouleen.thrift.guild
namespace go guild
namespace py guild

include "guild_header.thrift"
include "guild_member.thrift"
include "guild_change.thrift"
include "guild_apply.thrift"
include "guild_room.thrift"

service GuildService {
    // 分页查询公会列表
    guild_header.GuildHeaderPageResponse QueryGuildHeaderPage(1: guild_header.GuildHeaderRequest req)
    list<guild_header.GuildHeaderResponse> QueryGuildHeaderList(1: guild_header.GuildHeaderRequest req)
    guild_header.GuildHeaderResponse QueryGuildHeader(1: guild_header.GuildHeaderRequest req)
    // 创建公会信息
    bool CreateGuildHeader(1: guild_header.GuildHeaderRequest req)
    // 提交公会信息
    bool CommitGuildHeader(1: guild_header.GuildHeaderRequest req)
    // 修改公会信息
    bool UpdateGuildHeader(1: guild_header.GuildHeaderRequest req)
    // 删除公会信息
    bool DeleteGuildHeader(1: guild_header.GuildHeaderRequest req)

    // 分页查询公会成员列表
    guild_member.GuildMemberPageResponse QueryGuildMemberPage(1: guild_member.GuildMemberRequest req)
    list<guild_member.GuildMemberResponse> QueryGuildMemberList(1: guild_member.GuildMemberRequest req)
    guild_member.GuildMemberResponse QueryGuildMember(1: guild_member.GuildMemberRequest req)
    // 创建公会成员信息
    bool CreateGuildMember(1: guild_member.GuildMemberRequest req)
    // 修改公会成员信息
    bool UpdateGuildMember(1: guild_member.GuildMemberRequest req)
    // 删除公会成员信息
    bool DeleteGuildMember(1: guild_member.GuildMemberRequest req)

    // 分页查询公会变更列表
    guild_change.GuildChangePageResponse QueryGuildChangePage(1: guild_change.GuildChangeRequest req)
    list<guild_change.GuildChangeResponse> QueryGuildChangeList(1: guild_change.GuildChangeRequest req)
    guild_change.GuildChangeResponse QueryGuildChange(1: guild_change.GuildChangeRequest req)
    // 创建公会变更
    bool CreateGuildChange(1: guild_change.GuildChangeRequest req)
    // 修改公会变更
    bool UpdateGuildChange(1: guild_change.GuildChangeRequest req)
    // 删除公会变更
    bool DeleteGuildChange(1: guild_change.GuildChangeRequest req)

    // 分页查询公会人员申请列表
    guild_apply.GuildApplyPageResponse QueryGuildApplyPage(1: guild_apply.GuildApplyRequest req)
    list<guild_apply.GuildApplyResponse> QueryGuildApplyList(1: guild_apply.GuildApplyRequest req)
    guild_apply.GuildApplyResponse QueryGuildApply(1: guild_apply.GuildApplyRequest req)
    // 创建公会人员申请
    bool CreateGuildApply(1: guild_apply.GuildApplyRequest req)
    // 修改公会人员申请
    bool UpdateGuildApply(1: guild_apply.GuildApplyRequest req)
    // 提交公会人员申请
    bool CommitGuildApply(1: guild_apply.GuildApplyRequest req)
    // 审核人员申请
    bool ReviewGuildApply(1: guild_apply.GuildApplyRequest req)
    // 删除公会人员申请
    bool DeleteGuildApply(1: guild_apply.GuildApplyRequest req)

    // 分页查询公会房间列表
    guild_room.GuildRoomPageResponse QueryGuildRoomPage(1: guild_room.GuildRoomRequest req)
    list<guild_room.GuildRoomResponse> QueryGuildRoomList(1: guild_room.GuildRoomRequest req)
    guild_room.GuildRoomResponse QueryGuildRoom(1: guild_room.GuildRoomRequest req)
    // 创建公会房间信息
    bool CreateGuildRoom(1: guild_room.GuildRoomRequest req)
    // 修改公会房间信息
    bool UpdateGuildRoom(1: guild_room.GuildRoomRequest req)
    // 删除公会房间信息
    bool DeleteGuildRoom(1: guild_room.GuildRoomRequest req)
}