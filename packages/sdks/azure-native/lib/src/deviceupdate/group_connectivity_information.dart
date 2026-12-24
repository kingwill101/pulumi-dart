// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Group connectivity details.
class const GroupConnectivityInformation({
  /// List of customer visible FQDNs.
  final pulumi.Input<List<String>?>? customerVisibleFqdns,

  /// PrivateLinkService ARM region.
  final pulumi.Input<String?>? privateLinkServiceArmRegion,

  /// Redirect map ID.
  final pulumi.Input<String?>? redirectMapId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerVisibleFqdns': ?customerVisibleFqdns,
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
