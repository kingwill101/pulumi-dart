// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_auth_deploymentmanager_v2beta.dart';
import 'service_account_deploymentmanager_v2beta.dart';

/// The credential used by Deployment Manager and TypeProvider. Only one of the options is permitted.
class const CredentialDeploymentmanagerV2beta({
  /// Basic Auth Credential, only used by TypeProvider.
  final pulumi.Input<BasicAuthDeploymentmanagerV2beta?>? basicAuth,

  /// Service Account Credential, only used by Deployment.
  final pulumi.Input<ServiceAccountDeploymentmanagerV2beta?>? serviceAccount,

  /// Specify to use the project default credential, only supported by Deployment.
  final pulumi.Input<bool?>? useProjectDefault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuth':
          ?pulumi.Input.mapOptionalInputValue<
            BasicAuthDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(basicAuth, (value) => value.toMap()),
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAccountDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'useProjectDefault': ?useProjectDefault,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuth: pulumi.decodeOptionalObjectInput(
        map['basicAuth'],
        BasicAuthDeploymentmanagerV2beta.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        ServiceAccountDeploymentmanagerV2beta.fromMap,
      ),
      useProjectDefault: pulumi.decodeOptionalInput(
        map['useProjectDefault'],
        pulumi.decodeBool,
      ),
    );
  }
}
