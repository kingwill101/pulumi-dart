// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_quota_get_group_quota_subscription_args_doc}
/// Arguments for getGroupQuotaSubscription.
/// {@endtemplate}
/// {@macro pulumi_quota_get_group_quota_subscription_args_doc}
class const GetGroupQuotaSubscriptionArgs({
  /// The GroupQuota name. The name should be unique for the provided context tenantId/MgId.
  required final pulumi.Input<String> groupQuotaName,

  /// Management Group Id.
  required final pulumi.Input<String> managementGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupQuotaName': groupQuotaName,
      'managementGroupId': managementGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupQuotaName: pulumi.decodeInput(
        map['groupQuotaName'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
