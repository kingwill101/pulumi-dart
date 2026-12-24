// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Elastic Snapshot properties
class const ElasticSnapshotPropertiesResponse({
  /// Azure lifecycle management.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'provisioningState': provisioningState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
