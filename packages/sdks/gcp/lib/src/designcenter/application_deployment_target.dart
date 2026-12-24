// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_deployment_target_gke_deployment_target.dart';

class const ApplicationDeploymentTarget({
  /// The GKE deployment target.
  /// Structure is documented below.
  final pulumi.Input<ApplicationDeploymentTargetGkeDeploymentTarget?>?
  gkeDeploymentTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeDeploymentTarget':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationDeploymentTargetGkeDeploymentTarget,
            Map<String, dynamic>
          >(gkeDeploymentTarget, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gkeDeploymentTarget: pulumi.decodeOptionalObjectInput(
        map['gkeDeploymentTarget'],
        ApplicationDeploymentTargetGkeDeploymentTarget.fromMap,
      ),
    );
  }
}
