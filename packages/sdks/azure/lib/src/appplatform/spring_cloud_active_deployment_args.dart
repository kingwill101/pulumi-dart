// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_active_deployment_spring_cloud_active_deployment_args_doc}
/// The set of arguments for SpringCloudActiveDeployment.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_active_deployment_spring_cloud_active_deployment_args_doc}
class const SpringCloudActiveDeploymentArgs({
  /// Specifies the name of Spring Cloud Deployment which is going to be active.
  required final pulumi.Input<String> deploymentName,

  /// Specifies the id of the Spring Cloud Application. Changing this forces a new resource to be created.
  required final pulumi.Input<String> springCloudAppId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentName': deploymentName,
      'springCloudAppId': springCloudAppId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      springCloudAppId: pulumi.decodeInput(
        map['springCloudAppId'],
        pulumi.decodeString,
      ),
    );
  }
}
