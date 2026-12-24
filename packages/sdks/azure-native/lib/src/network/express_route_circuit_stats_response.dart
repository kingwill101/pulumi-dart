// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains stats associated with the peering.
class const ExpressRouteCircuitStatsResponse({
  /// The Primary BytesIn of the peering.
  final pulumi.Input<double?>? primarybytesIn,

  /// The primary BytesOut of the peering.
  final pulumi.Input<double?>? primarybytesOut,

  /// The secondary BytesIn of the peering.
  final pulumi.Input<double?>? secondarybytesIn,

  /// The secondary BytesOut of the peering.
  final pulumi.Input<double?>? secondarybytesOut,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primarybytesIn': ?primarybytesIn,
      'primarybytesOut': ?primarybytesOut,
      'secondarybytesIn': ?secondarybytesIn,
      'secondarybytesOut': ?secondarybytesOut,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primarybytesIn: pulumi.decodeOptionalInput(
        map['primarybytesIn'],
        pulumi.decodeNumber,
      ),
      primarybytesOut: pulumi.decodeOptionalInput(
        map['primarybytesOut'],
        pulumi.decodeNumber,
      ),
      secondarybytesIn: pulumi.decodeOptionalInput(
        map['secondarybytesIn'],
        pulumi.decodeNumber,
      ),
      secondarybytesOut: pulumi.decodeOptionalInput(
        map['secondarybytesOut'],
        pulumi.decodeNumber,
      ),
    );
  }
}
