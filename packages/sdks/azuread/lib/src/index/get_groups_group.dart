// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGroupsGroup({
  /// The display name of the group.
  required final pulumi.Input<String> displayName,

  /// Whether the returned groups should be mail-enabled. By itself this does not exclude security-enabled groups. Setting this to `true` ensures all groups are mail-enabled, and setting to `false` ensures that all groups are _not_ mail-enabled. To ignore this filter, omit the property or set it to null. Cannot be specified together with `objectIds`.
  required final pulumi.Input<bool> mailEnabled,

  /// The object ID of the group.
  required final pulumi.Input<String> objectId,

  /// Whether the returned groups should be security-enabled. By itself this does not exclude mail-enabled groups. Setting this to `true` ensures all groups are security-enabled, and setting to `false` ensures that all groups are _not_ security-enabled. To ignore this filter, omit the property or set it to null. Cannot be specified together with `objectIds`.
  ///
  /// &gt; One of `displayNames`, `displayNamePrefix`, `objectIds` or `returnAll` should be specified. Either `displayName` or `objectIds` _may_ be specified as an empty list, in which case no results will be returned.
  required final pulumi.Input<bool> securityEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'mailEnabled': mailEnabled,
      'objectId': objectId,
      'securityEnabled': securityEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      mailEnabled: pulumi.decodeInput(map['mailEnabled'], pulumi.decodeBool),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      securityEnabled: pulumi.decodeInput(
        map['securityEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
