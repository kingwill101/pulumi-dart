// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SpringCloudActiveDeployment resources.
class const SpringCloudActiveDeploymentState({
  /// Specifies the name of Spring Cloud Deployment which is going to be active.
  final pulumi.Input<String?>? deploymentName,

  /// Specifies the id of the Spring Cloud Application. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? springCloudAppId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentName': ?deploymentName,
      'springCloudAppId': ?springCloudAppId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      springCloudAppId: pulumi.decodeOptionalInput(
        map['springCloudAppId'],
        pulumi.decodeString,
      ),
    );
  }
}
