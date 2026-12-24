// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCapacityPoolVolumeGroupIdForLdapUser.
class const GetCapacityPoolVolumeGroupIdForLdapUserResult({
  /// Group Id list
  final List<String>? groupIdsForLdapUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupIdsForLdapUser': ?groupIdsForLdapUser};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIdsForLdapUser: pulumi.decodeOptional(
        map['groupIdsForLdapUser'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
