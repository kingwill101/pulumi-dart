// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Region resources.
class const RegionState({
  /// The ID of the target account when managing member accounts. Will manage current user's account by default if omitted. To use this parameter, the caller must be an identity in the organization's management account or a delegated administrator account. The specified account ID must also be a member account in the same organization. The organization must have all features enabled, and the organization must have trusted access enabled for the Account Management service, and optionally a delegated admin account assigned.
  final pulumi.Input<String?>? accountId,

  /// Whether the region is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The region opt status.
  final pulumi.Input<String?>? optStatus,

  /// The region name to manage.
  final pulumi.Input<String?>? regionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'enabled': ?enabled,
      'optStatus': ?optStatus,
      'regionName': ?regionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      optStatus: pulumi.decodeOptionalInput(
        map['optStatus'],
        pulumi.decodeString,
      ),
      regionName: pulumi.decodeOptionalInput(
        map['regionName'],
        pulumi.decodeString,
      ),
    );
  }
}
