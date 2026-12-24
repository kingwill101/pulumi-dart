// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_task_task_invocation_parameters_run_command_parameters_cloudwatch_config.dart';
import 'maintenance_window_task_task_invocation_parameters_run_command_parameters_notification_config.dart';
import 'maintenance_window_task_task_invocation_parameters_run_command_parameters_parameter.dart';

class const MaintenanceWindowTaskTaskInvocationParametersRunCommandParameters({
  /// Configuration options for sending command output to CloudWatch Logs. Documented below.
  final pulumi.Input<
    MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersCloudwatchConfig?
  >?
  cloudwatchConfig,

  /// Information about the command(s) to execute.
  final pulumi.Input<String?>? comment,

  /// The SHA-256 or SHA-1 hash created by the system when the document was created. SHA-1 hashes have been deprecated.
  final pulumi.Input<String?>? documentHash,

  /// SHA-256 or SHA-1. SHA-1 hashes have been deprecated. Valid values: `Sha256` and `Sha1`
  final pulumi.Input<String?>? documentHashType,

  /// The version of an Automation document to use during task execution.
  final pulumi.Input<String?>? documentVersion,

  /// Configurations for sending notifications about command status changes on a per-instance basis. Documented below.
  final pulumi.Input<
    MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersNotificationConfig?
  >?
  notificationConfig,

  /// The name of the Amazon S3 bucket.
  final pulumi.Input<String?>? outputS3Bucket,

  /// The Amazon S3 bucket subfolder.
  final pulumi.Input<String?>? outputS3KeyPrefix,

  /// The parameters for the RUN_COMMAND task execution. Documented below.
  final pulumi.Input<
    List<
      MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersParameter
    >?
  >?
  parameters,

  /// ARN of the AWS Identity and Access Management (IAM) service role to use to publish Amazon Simple Notification Service (Amazon SNS) notifications for maintenance window Run Command tasks.
  final pulumi.Input<String?>? serviceRoleArn,

  /// If this time is reached and the command has not already started executing, it doesn't run.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersCloudwatchConfig,
            Map<String, dynamic>
          >(cloudwatchConfig, (value) => value.toMap()),
      'comment': ?comment,
      'documentHash': ?documentHash,
      'documentHashType': ?documentHashType,
      'documentVersion': ?documentVersion,
      'notificationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersNotificationConfig,
            Map<String, dynamic>
          >(notificationConfig, (value) => value.toMap()),
      'outputS3Bucket': ?outputS3Bucket,
      'outputS3KeyPrefix': ?outputS3KeyPrefix,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersParameter
            >,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceRoleArn': ?serviceRoleArn,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchConfig: pulumi.decodeOptionalObjectInput(
        map['cloudwatchConfig'],
        MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersCloudwatchConfig
            .fromMap,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      documentHash: pulumi.decodeOptionalInput(
        map['documentHash'],
        pulumi.decodeString,
      ),
      documentHashType: pulumi.decodeOptionalInput(
        map['documentHashType'],
        pulumi.decodeString,
      ),
      documentVersion: pulumi.decodeOptionalInput(
        map['documentVersion'],
        pulumi.decodeString,
      ),
      notificationConfig: pulumi.decodeOptionalObjectInput(
        map['notificationConfig'],
        MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersNotificationConfig
            .fromMap,
      ),
      outputS3Bucket: pulumi.decodeOptionalInput(
        map['outputS3Bucket'],
        pulumi.decodeString,
      ),
      outputS3KeyPrefix: pulumi.decodeOptionalInput(
        map['outputS3KeyPrefix'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersParameter
              .fromMap,
        ),
      ),
      serviceRoleArn: pulumi.decodeOptionalInput(
        map['serviceRoleArn'],
        pulumi.decodeString,
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
