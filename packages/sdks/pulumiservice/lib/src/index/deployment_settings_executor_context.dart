// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_settings_executor_image_credentials.dart';

/// The executor context defines information about the executor where the deployment is executed. If unspecified, the default 'pulumi/pulumi' image is used.
class const DeploymentSettingsExecutorContext({
  /// Credentials for pulling `executorImage` from a private container registry. Only needed when the image is not publicly accessible.
  final pulumi.Input<DeploymentSettingsExecutorImageCredentials?>? credentials,

  /// Allows overriding the default executor image with a custom image. E.g. 'pulumi/pulumi-nodejs:latest'
  required final pulumi.Input<String> executorImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsExecutorImageCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'executorImage': executorImage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        DeploymentSettingsExecutorImageCredentials.fromMap,
      ),
      executorImage: pulumi.decodeInput(
        map['executorImage'],
        pulumi.decodeString,
      ),
    );
  }
}
