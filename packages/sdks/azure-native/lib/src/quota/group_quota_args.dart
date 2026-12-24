// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_quotas_entity_properties.dart';

/// {@template pulumi_quota_group_quota_args_doc}
/// The set of arguments for GroupQuota.
/// {@endtemplate}
/// {@macro pulumi_quota_group_quota_args_doc}
class const GroupQuotaArgs({
  /// The GroupQuota name. The name should be unique for the provided context tenantId/MgId.
  final pulumi.Input<String?>? groupQuotaName,

  /// Management Group Id.
  required final pulumi.Input<String> managementGroupId,
  final pulumi.Input<GroupQuotasEntityProperties?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupQuotaName': ?groupQuotaName,
      'managementGroupId': managementGroupId,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            GroupQuotasEntityProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupQuotaName: pulumi.decodeOptionalInput(
        map['groupQuotaName'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        GroupQuotasEntityProperties.fromMap,
      ),
    );
  }
}
