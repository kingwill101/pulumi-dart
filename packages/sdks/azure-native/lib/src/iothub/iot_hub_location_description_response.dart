// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Public representation of one of the locations where a resource is provisioned.
class const IotHubLocationDescriptionResponse({
  /// The name of the Azure region
  final pulumi.Input<String?>? location,

  /// The role of the region, can be either primary or secondary. The primary region is where the IoT hub is currently provisioned. The secondary region is the Azure disaster recovery (DR) paired region and also the region where the IoT hub can failover to.
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': ?location, 'role': ?role};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
