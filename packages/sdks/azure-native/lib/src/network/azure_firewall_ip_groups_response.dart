// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IpGroups associated with azure firewall.
class const AzureFirewallIpGroupsResponse({
  /// The iteration number.
  required final pulumi.Input<String> changeNumber,

  /// Resource ID.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'changeNumber': changeNumber, 'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeNumber: pulumi.decodeInput(
        map['changeNumber'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
