// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scaling settings applied at the service level rather than at the revision level.
class const GoogleCloudRunV2ServiceScalingResponse({
  /// total min instances for the service. This number of instances is divided among all revisions with specified traffic based on the percent of traffic they are receiving. (ALPHA)
  required final pulumi.Input<int> minInstanceCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minInstanceCount': minInstanceCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minInstanceCount: pulumi.decodeInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
