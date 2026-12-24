// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The predicted changes to the deployment stack management status of the resource.
class const DeploymentStacksWhatIfResourceChangeResponseManagementStatusChange({
  /// The predicted value after the deployment is executed.
  final pulumi.Input<String?>? after,

  /// The predicted value before the deployment is executed.
  final pulumi.Input<String?>? before,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'after': ?after, 'before': ?before};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      after: pulumi.decodeOptionalInput(map['after'], pulumi.decodeString),
      before: pulumi.decodeOptionalInput(map['before'], pulumi.decodeString),
    );
  }
}
