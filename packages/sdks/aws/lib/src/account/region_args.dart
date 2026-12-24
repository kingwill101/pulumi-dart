// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_account_region_region_args_doc}
/// The set of arguments for Region.
/// {@endtemplate}
/// {@macro pulumi_account_region_region_args_doc}
class const RegionArgs({
  /// The ID of the target account when managing member accounts. Will manage current user's account by default if omitted. To use this parameter, the caller must be an identity in the organization's management account or a delegated administrator account. The specified account ID must also be a member account in the same organization. The organization must have all features enabled, and the organization must have trusted access enabled for the Account Management service, and optionally a delegated admin account assigned.
  final pulumi.Input<String?>? accountId,

  /// Whether the region is enabled.
  required final pulumi.Input<bool> enabled,

  /// The region name to manage.
  required final pulumi.Input<String> regionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'enabled': enabled,
      'regionName': regionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      regionName: pulumi.decodeInput(map['regionName'], pulumi.decodeString),
    );
  }
}
