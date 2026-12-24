// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';
import 'recovery_groups_setting_response.dart';
import 'recovery_plan_failover_operation_status_response.dart';
import 'recovery_plan_operation_status_response.dart';

/// Properties of the recovery orchestration plan.
class const RecoveryPlanPropertiesResponse({
  /// Error details associated with the resource.
  required final pulumi.Input<ErrorDetailResponse> errorDetails,

  /// The status of the most recent failover operation executed.
  required final pulumi.Input<RecoveryPlanFailoverOperationStatusResponse>
  latestFailoverStatus,

  /// The status of the most recent validation performed.
  required final pulumi.Input<RecoveryPlanOperationStatusResponse>
  latestValidationStatus,

  /// A description of the recovery orchestration plan.
  required final pulumi.Input<String> planDescription,

  /// The current state of the recovery orchestration plan.
  required final pulumi.Input<String> planState,

  /// The provisioning state of the recovery orchestration plan.
  required final pulumi.Input<String> provisioningState,

  /// Settings for the recovery orchestration groups associated with the recovery orchestration plan.
  required final pulumi.Input<RecoveryGroupsSettingResponse>
  recoveryGroupsSetting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            errorDetails,
            (value) => value.toMap(),
          ),
      'latestFailoverStatus':
          pulumi.Input.mapInputValue<
            RecoveryPlanFailoverOperationStatusResponse,
            Map<String, dynamic>
          >(latestFailoverStatus, (value) => value.toMap()),
      'latestValidationStatus':
          pulumi.Input.mapInputValue<
            RecoveryPlanOperationStatusResponse,
            Map<String, dynamic>
          >(latestValidationStatus, (value) => value.toMap()),
      'planDescription': planDescription,
      'planState': planState,
      'provisioningState': provisioningState,
      'recoveryGroupsSetting':
          pulumi.Input.mapInputValue<
            RecoveryGroupsSettingResponse,
            Map<String, dynamic>
          >(recoveryGroupsSetting, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeObjectInput(
        map['errorDetails'],
        ErrorDetailResponse.fromMap,
      ),
      latestFailoverStatus: pulumi.decodeObjectInput(
        map['latestFailoverStatus'],
        RecoveryPlanFailoverOperationStatusResponse.fromMap,
      ),
      latestValidationStatus: pulumi.decodeObjectInput(
        map['latestValidationStatus'],
        RecoveryPlanOperationStatusResponse.fromMap,
      ),
      planDescription: pulumi.decodeInput(
        map['planDescription'],
        pulumi.decodeString,
      ),
      planState: pulumi.decodeInput(map['planState'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      recoveryGroupsSetting: pulumi.decodeObjectInput(
        map['recoveryGroupsSetting'],
        RecoveryGroupsSettingResponse.fromMap,
      ),
    );
  }
}
