// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scaling settings applied at the service level rather than at the revision level.
class const GoogleCloudRunV2ServiceScaling({
  /// total min instances for the service. This number of instances is divided among all revisions with specified traffic based on the percent of traffic they are receiving. (ALPHA)
  final pulumi.Input<int?>? minInstanceCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minInstanceCount': ?minInstanceCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minInstanceCount: pulumi.decodeOptionalInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
