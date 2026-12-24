// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Grafana Snapshots settings
class const SnapshotsResponse({
  /// Set to false to disable external snapshot publish endpoint
  final pulumi.Input<bool?>? externalEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'externalEnabled': ?externalEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalEnabled: pulumi.decodeOptionalInput(
        map['externalEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
