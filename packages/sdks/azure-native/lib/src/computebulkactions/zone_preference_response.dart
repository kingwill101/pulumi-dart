// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Zone preferences for LaunchBulkInstancesOperation zone allocation policy.
class const ZonePreferenceResponse({
  /// The rank of the zone. This is used with 'Prioritized' ZoneDistributionStrategy.
  /// The lower the number, the higher the priority, starting with 0.
  /// 0 is the highest rank. If not specified, defaults to lowest rank.
  final pulumi.Input<int?>? rank,

  /// Name of the zone.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rank': ?rank, 'zone': zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rank: pulumi.decodeOptionalInput(map['rank'], pulumi.decodeInt),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
