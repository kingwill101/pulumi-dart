// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remediation_configuration_execution_controls.dart';
import 'remediation_configuration_parameter.dart';

/// Input properties used for looking up and filtering RemediationConfiguration resources.
class const RemediationConfigurationState({
  /// ARN of the Config Remediation Configuration.
  final pulumi.Input<String?>? arn,

  /// Remediation is triggered automatically if `true`.
  final pulumi.Input<bool?>? automatic,

  /// Name of the AWS Config rule.
  final pulumi.Input<String?>? configRuleName,

  /// Configuration block for execution controls. See below.
  final pulumi.Input<RemediationConfigurationExecutionControls?>?
  executionControls,

  /// Maximum number of failed attempts for auto-remediation. If you do not select a number, the default is 5.
  final pulumi.Input<int?>? maximumAutomaticAttempts,

  /// Can be specified multiple times for each parameter. Each parameter block supports arguments below.
  final pulumi.Input<List<RemediationConfigurationParameter>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Type of resource.
  final pulumi.Input<String?>? resourceType,

  /// Maximum time in seconds that AWS Config runs auto-remediation. If you do not select a number, the default is 60 seconds.
  final pulumi.Input<int?>? retryAttemptSeconds,

  /// Target ID is the name of the public document.
  final pulumi.Input<String?>? targetId,

  /// Type of the target. Target executes remediation. For example, SSM document.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? targetType,

  /// Version of the target. For example, version of the SSM document
  final pulumi.Input<String?>? targetVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'automatic': ?automatic,
      'configRuleName': ?configRuleName,
      'executionControls':
          ?pulumi.Input.mapOptionalInputValue<
            RemediationConfigurationExecutionControls,
            Map<String, dynamic>
          >(executionControls, (value) => value.toMap()),
      'maximumAutomaticAttempts': ?maximumAutomaticAttempts,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RemediationConfigurationParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  RemediationConfigurationParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'resourceType': ?resourceType,
      'retryAttemptSeconds': ?retryAttemptSeconds,
      'targetId': ?targetId,
      'targetType': ?targetType,
      'targetVersion': ?targetVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      automatic: pulumi.decodeOptionalInput(
        map['automatic'],
        pulumi.decodeBool,
      ),
      configRuleName: pulumi.decodeOptionalInput(
        map['configRuleName'],
        pulumi.decodeString,
      ),
      executionControls: pulumi.decodeOptionalObjectInput(
        map['executionControls'],
        RemediationConfigurationExecutionControls.fromMap,
      ),
      maximumAutomaticAttempts: pulumi.decodeOptionalInput(
        map['maximumAutomaticAttempts'],
        pulumi.decodeInt,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          RemediationConfigurationParameter.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      retryAttemptSeconds: pulumi.decodeOptionalInput(
        map['retryAttemptSeconds'],
        pulumi.decodeInt,
      ),
      targetId: pulumi.decodeOptionalInput(
        map['targetId'],
        pulumi.decodeString,
      ),
      targetType: pulumi.decodeOptionalInput(
        map['targetType'],
        pulumi.decodeString,
      ),
      targetVersion: pulumi.decodeOptionalInput(
        map['targetVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
