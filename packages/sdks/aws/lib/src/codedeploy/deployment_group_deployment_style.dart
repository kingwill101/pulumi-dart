// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentGroupDeploymentStyle({
  /// Indicates whether to route deployment traffic behind a load balancer. Valid Values are `WITH_TRAFFIC_CONTROL` or `WITHOUT_TRAFFIC_CONTROL`. Default is `WITHOUT_TRAFFIC_CONTROL`.
  final pulumi.Input<String?>? deploymentOption,

  /// Indicates whether to run an in-place deployment or a blue/green deployment. Valid Values are `IN_PLACE` or `BLUE_GREEN`. Default is `IN_PLACE`.
  ///
  /// _Only one `deploymentStyle` is allowed_.
  final pulumi.Input<String?>? deploymentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentOption': ?deploymentOption,
      'deploymentType': ?deploymentType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentOption: pulumi.decodeOptionalInput(
        map['deploymentOption'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeOptionalInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
    );
  }
}
