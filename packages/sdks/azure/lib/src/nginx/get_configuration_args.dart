// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_nginx_get_configuration_get_configuration_args_doc}
/// Arguments for getConfiguration.
/// {@endtemplate}
/// {@macro pulumi_nginx_get_configuration_get_configuration_args_doc}
class const GetConfigurationArgs({
  /// The ID of the Nginx Deployment.
  required final pulumi.Input<String> nginxDeploymentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nginxDeploymentId': nginxDeploymentId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nginxDeploymentId: pulumi.decodeInput(
        map['nginxDeploymentId'],
        pulumi.decodeString,
      ),
    );
  }
}
