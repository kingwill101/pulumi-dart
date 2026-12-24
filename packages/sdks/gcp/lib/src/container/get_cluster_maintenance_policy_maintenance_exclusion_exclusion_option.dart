// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterMaintenancePolicyMaintenanceExclusionExclusionOption({
  /// The behavior of the exclusion end time.
  required final pulumi.Input<String> endTimeBehavior,

  /// The scope of automatic upgrades to restrict in the exclusion window.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTimeBehavior': endTimeBehavior,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTimeBehavior: pulumi.decodeInput(
        map['endTimeBehavior'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
