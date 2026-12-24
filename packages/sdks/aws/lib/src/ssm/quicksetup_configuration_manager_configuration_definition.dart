// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QuicksetupConfigurationManagerConfigurationDefinition({
  final pulumi.Input<String?>? id,
  final pulumi.Input<String?>? localDeploymentAdministrationRoleArn,

  /// Name of the IAM role used to deploy local configurations.
  final pulumi.Input<String?>? localDeploymentExecutionRoleName,

  /// Parameters for the configuration definition type. Parameters for configuration definitions vary based the configuration type. See the [AWS API documentation](https://docs.aws.amazon.com/quick-setup/latest/APIReference/API_ConfigurationDefinitionInput.html) for a complete list of parameters for each configuration type.
  required final pulumi.Input<Map<String, String>> parameters,

  /// Type of the Quick Setup configuration.
  required final pulumi.Input<String> type,

  /// Version of the Quick Setup type to use.
  final pulumi.Input<String?>? typeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'localDeploymentAdministrationRoleArn':
          ?localDeploymentAdministrationRoleArn,
      'localDeploymentExecutionRoleName': ?localDeploymentExecutionRoleName,
      'parameters': parameters,
      'type': type,
      'typeVersion': ?typeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      localDeploymentAdministrationRoleArn: pulumi.decodeOptionalInput(
        map['localDeploymentAdministrationRoleArn'],
        pulumi.decodeString,
      ),
      localDeploymentExecutionRoleName: pulumi.decodeOptionalInput(
        map['localDeploymentExecutionRoleName'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      typeVersion: pulumi.decodeOptionalInput(
        map['typeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
