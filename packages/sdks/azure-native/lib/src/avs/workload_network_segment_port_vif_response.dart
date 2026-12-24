// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Ports and any VIF attached to segment.
class const WorkloadNetworkSegmentPortVifResponse({
  /// Name of port or VIF attached to segment.
  final pulumi.Input<String?>? portName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'portName': ?portName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portName: pulumi.decodeOptionalInput(
        map['portName'],
        pulumi.decodeString,
      ),
    );
  }
}
