// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApiKey resources.
class const ApiKeyState({
  /// The RFC3339 formatted date-time after which this Dataplane API Key is no longer valid. The maximum value is now+2y.
  final pulumi.Input<String?>? endDateTime,

  /// The first three characters of the secret text to help identify it in use.
  final pulumi.Input<String?>? hint,

  /// The name of the NGINX Dataplane API Key. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the NGINX Deployment that the API key is associated with. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? nginxDeploymentId,

  /// The value used as the Dataplane API Key. The API key requirements can be found in the [NGINXaaS Documentation](https://docs.nginx.com/nginxaas/azure/quickstart/loadbalancer-kubernetes/#create-an-nginxaas-data-plane-api-key).
  final pulumi.Input<String?>? secretText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDateTime': ?endDateTime,
      'hint': ?hint,
      'name': ?name,
      'nginxDeploymentId': ?nginxDeploymentId,
      'secretText': ?secretText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDateTime: pulumi.decodeOptionalInput(
        map['endDateTime'],
        pulumi.decodeString,
      ),
      hint: pulumi.decodeOptionalInput(map['hint'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nginxDeploymentId: pulumi.decodeOptionalInput(
        map['nginxDeploymentId'],
        pulumi.decodeString,
      ),
      secretText: pulumi.decodeOptionalInput(
        map['secretText'],
        pulumi.decodeString,
      ),
    );
  }
}
