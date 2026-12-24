// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for revision-level scaling settings.
class const GoogleCloudRunV2RevisionScalingResponse({
  /// Maximum number of serving instances that this resource should have.
  required final pulumi.Input<int> maxInstanceCount,

  /// Minimum number of serving instances that this resource should have.
  required final pulumi.Input<int> minInstanceCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxInstanceCount': maxInstanceCount,
      'minInstanceCount': minInstanceCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxInstanceCount: pulumi.decodeInput(
        map['maxInstanceCount'],
        pulumi.decodeInt,
      ),
      minInstanceCount: pulumi.decodeInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
