// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_auth_response_deploymentmanager_v2beta.dart';
import 'service_account_response_deploymentmanager_v2beta.dart';

/// The credential used by Deployment Manager and TypeProvider. Only one of the options is permitted.
class const CredentialResponseDeploymentmanagerV2beta({
  /// Basic Auth Credential, only used by TypeProvider.
  required final pulumi.Input<BasicAuthResponseDeploymentmanagerV2beta>
  basicAuth,

  /// Service Account Credential, only used by Deployment.
  required final pulumi.Input<ServiceAccountResponseDeploymentmanagerV2beta>
  serviceAccount,

  /// Specify to use the project default credential, only supported by Deployment.
  required final pulumi.Input<bool> useProjectDefault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuth':
          pulumi.Input.mapInputValue<
            BasicAuthResponseDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(basicAuth, (value) => value.toMap()),
      'serviceAccount':
          pulumi.Input.mapInputValue<
            ServiceAccountResponseDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'useProjectDefault': useProjectDefault,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuth: pulumi.decodeObjectInput(
        map['basicAuth'],
        BasicAuthResponseDeploymentmanagerV2beta.fromMap,
      ),
      serviceAccount: pulumi.decodeObjectInput(
        map['serviceAccount'],
        ServiceAccountResponseDeploymentmanagerV2beta.fromMap,
      ),
      useProjectDefault: pulumi.decodeInput(
        map['useProjectDefault'],
        pulumi.decodeBool,
      ),
    );
  }
}
