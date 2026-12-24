// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationFeatureTargetingFilterGroup({
  /// The name of the group.
  required final pulumi.Input<String> name,

  /// Rollout percentage of the group.
  required final pulumi.Input<int> rolloutPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'rolloutPercentage': rolloutPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rolloutPercentage: pulumi.decodeInput(
        map['rolloutPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
