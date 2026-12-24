// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autonomous_database_secrets_manager_integration_timeouts.dart';

/// Input properties used for looking up and filtering AutonomousDatabaseSecretsManagerIntegration resources.
class const AutonomousDatabaseSecretsManagerIntegrationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the Oracle-managed service role that assumes the customer-managed IAM role.
  final pulumi.Input<String?>? roleArn,

  /// Current lifecycle status of the service role.
  final pulumi.Input<String?>? status,

  /// Additional lifecycle-status information, if available.
  final pulumi.Input<String?>? statusReason,
  final pulumi.Input<AutonomousDatabaseSecretsManagerIntegrationTimeouts?>?
  timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'roleArn': ?roleArn,
      'status': ?status,
      'statusReason': ?statusReason,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseSecretsManagerIntegrationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AutonomousDatabaseSecretsManagerIntegrationTimeouts.fromMap,
      ),
    );
  }
}
