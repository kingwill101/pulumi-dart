// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_nginx_get_api_key_get_api_key_args_doc}
/// Arguments for getApiKey.
/// {@endtemplate}
/// {@macro pulumi_nginx_get_api_key_get_api_key_args_doc}
class const GetApiKeyArgs({
  /// The name of the NGINX Dataplane API Key.
  required final pulumi.Input<String> name,

  /// The ID of the NGINX Deployment that the API key is associated with.
  required final pulumi.Input<String> nginxDeploymentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'nginxDeploymentId': nginxDeploymentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nginxDeploymentId: pulumi.decodeInput(
        map['nginxDeploymentId'],
        pulumi.decodeString,
      ),
    );
  }
}
