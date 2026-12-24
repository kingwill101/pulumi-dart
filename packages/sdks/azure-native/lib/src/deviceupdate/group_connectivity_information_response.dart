// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Group connectivity details.
class const GroupConnectivityInformationResponse({
  /// List of customer visible FQDNs.
  final pulumi.Input<List<String>?>? customerVisibleFqdns,

  /// Group ID.
  required final pulumi.Input<String> groupId,

  /// Internal FQDN.
  required final pulumi.Input<String> internalFqdn,

  /// Member name.
  required final pulumi.Input<String> memberName,

  /// PrivateLinkService ARM region.
  final pulumi.Input<String?>? privateLinkServiceArmRegion,

  /// Redirect map ID.
  final pulumi.Input<String?>? redirectMapId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerVisibleFqdns': ?customerVisibleFqdns,
      'groupId': groupId,
      'internalFqdn': internalFqdn,
      'memberName': memberName,
      'privateLinkServiceArmRegion': ?privateLinkServiceArmRegion,
      'redirectMapId': ?redirectMapId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerVisibleFqdns: pulumi.decodeOptionalInput(
        map['customerVisibleFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      internalFqdn: pulumi.decodeInput(
        map['internalFqdn'],
        pulumi.decodeString,
      ),
      memberName: pulumi.decodeInput(map['memberName'], pulumi.decodeString),
      privateLinkServiceArmRegion: pulumi.decodeOptionalInput(
        map['privateLinkServiceArmRegion'],
        pulumi.decodeString,
      ),
      redirectMapId: pulumi.decodeOptionalInput(
        map['redirectMapId'],
        pulumi.decodeString,
      ),
    );
  }
}
