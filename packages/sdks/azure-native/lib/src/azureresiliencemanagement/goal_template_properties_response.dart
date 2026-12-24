// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Definition of goal template property.
class const GoalTemplatePropertiesResponse({
  /// Details of any errors encountered during the operation.
  required final pulumi.Input<ErrorDetailResponse> errorDetails,

  /// Type of Goal Template created by customer
  required final pulumi.Input<String> goalType,

  /// Provisioning state
  required final pulumi.Input<String> provisioningState,

  /// Regional recovery point objective specified by customer. eg, PT15M for 15 minutes
  final pulumi.Input<String?>? regionalRecoveryPointObjective,

  /// Regional recovery time objective specified by customer. eg, PT15M for 15 minutes
  final pulumi.Input<String?>? regionalRecoveryTimeObjective,

  /// Option specified by customer under disaster recovery section of goal template
  final pulumi.Input<String?>? requireDisasterRecovery,

  /// Option specified by customer under high availability section of goal template
  final pulumi.Input<String?>? requireHighAvailability,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            errorDetails,
            (value) => value.toMap(),
          ),
      'goalType': goalType,
      'provisioningState': provisioningState,
      'regionalRecoveryPointObjective': ?regionalRecoveryPointObjective,
      'regionalRecoveryTimeObjective': ?regionalRecoveryTimeObjective,
      'requireDisasterRecovery': ?requireDisasterRecovery,
      'requireHighAvailability': ?requireHighAvailability,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeObjectInput(
        map['errorDetails'],
        ErrorDetailResponse.fromMap,
      ),
      goalType: pulumi.decodeInput(map['goalType'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      regionalRecoveryPointObjective: pulumi.decodeOptionalInput(
        map['regionalRecoveryPointObjective'],
        pulumi.decodeString,
      ),
      regionalRecoveryTimeObjective: pulumi.decodeOptionalInput(
        map['regionalRecoveryTimeObjective'],
        pulumi.decodeString,
      ),
      requireDisasterRecovery: pulumi.decodeOptionalInput(
        map['requireDisasterRecovery'],
        pulumi.decodeString,
      ),
      requireHighAvailability: pulumi.decodeOptionalInput(
        map['requireHighAvailability'],
        pulumi.decodeString,
      ),
    );
  }
}
