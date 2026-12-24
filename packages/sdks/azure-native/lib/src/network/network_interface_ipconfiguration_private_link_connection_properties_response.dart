// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PrivateLinkConnection properties for the network interface.
class const NetworkInterfaceIPConfigurationPrivateLinkConnectionPropertiesResponse({
  /// List of FQDNs for current private link connection.
  required final pulumi.Input<List<String>> fqdns,

  /// The group ID for current private link connection.
  required final pulumi.Input<String> groupId,

  /// The required member name for current private link connection.
  required final pulumi.Input<String> requiredMemberName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdns': fqdns,
      'groupId': groupId,
      'requiredMemberName': requiredMemberName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdns: pulumi.decodeInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      requiredMemberName: pulumi.decodeInput(
        map['requiredMemberName'],
        pulumi.decodeString,
      ),
    );
  }
}
