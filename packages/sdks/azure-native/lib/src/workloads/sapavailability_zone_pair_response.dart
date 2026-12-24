// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SAP Availability Zone Pair.
class const SAPAvailabilityZonePairResponse({
  /// The zone A.
  final pulumi.Input<double?>? zoneA,

  /// The zone B.
  final pulumi.Input<double?>? zoneB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zoneA': ?zoneA, 'zoneB': ?zoneB};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      zoneA: pulumi.decodeOptionalInput(map['zoneA'], pulumi.decodeNumber),
      zoneB: pulumi.decodeOptionalInput(map['zoneB'], pulumi.decodeNumber),
    );
  }
}
