// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainClusterConfigZoneAwarenessConfig({
  /// Number of Availability Zones for the domain to use with `zoneAwarenessEnabled`. Defaults to `2`. Valid values: `2` or `3`.
  final pulumi.Input<int?>? availabilityZoneCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'availabilityZoneCount': ?availabilityZoneCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneCount: pulumi.decodeOptionalInput(
        map['availabilityZoneCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
