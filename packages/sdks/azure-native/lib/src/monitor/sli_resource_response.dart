// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'amw_account_response.dart';
import 'baseline_properties_response.dart';
import 'execution_state_response.dart';
import 'metric_response.dart';
import 'sli_properties_response.dart';

/// Defines the root level properties of an SLI resource.
class const SliResourceResponse({
  /// Defines the SLO baseline associated with the SLI.
  required final pulumi.Input<BaselinePropertiesResponse> baselineProperties,

  /// Specifies the category of the SLI, used to classify signals such as Availability and Latency.
  required final pulumi.Input<String> category,

  /// A user-provided description of the SLI, with a maximum length of 1000 characters.
  required final pulumi.Input<String> description,

  /// Destination AMW accounts.
  required final pulumi.Input<List<AmwAccountResponse>> destinationAmwAccounts,

  /// The destination Azure Monitor Workspace (AMW) accounts where the SLI emits metrics.
  required final pulumi.Input<List<MetricResponse>> destinationMetrics,

  /// A flag to determine whether alert is enabled.
  required final pulumi.Input<bool> enableAlert,

  /// Determines how the SLI is evaluated—either based on request counts or time windows.
  required final pulumi.Input<String> evaluationType,

  /// Indicates the current execution status of the SLI resource in ARM responses.
  required final pulumi.Input<ExecutionStateResponse> executionState,

  /// Indicates the provisioning status of the last operation.
  required final pulumi.Input<dynamic> provisioningState,

  /// Defines the SLI properties associated with the SLI.
  required final pulumi.Input<SliPropertiesResponse> sliProperties,

  /// The streaming rule Id associated with the Sli resource.
  required final pulumi.Input<String> streamingRuleId,

  /// The streaming rule last updated timestamp associated with the Sli resource.
  required final pulumi.Input<String> streamingRuleLastUpdatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baselineProperties':
          pulumi.Input.mapInputValue<
            BaselinePropertiesResponse,
            Map<String, dynamic>
          >(baselineProperties, (value) => value.toMap()),
      'category': category,
      'description': description,
      'destinationAmwAccounts':
          pulumi.Input.mapInputValue<
            List<AmwAccountResponse>,
            List<Map<String, dynamic>>
          >(
            destinationAmwAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  AmwAccountResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationMetrics':
          pulumi.Input.mapInputValue<
            List<MetricResponse>,
            List<Map<String, dynamic>>
          >(
            destinationMetrics,
            (value) =>
                pulumi.Input.encodeList<MetricResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'enableAlert': enableAlert,
      'evaluationType': evaluationType,
      'executionState':
          pulumi.Input.mapInputValue<
            ExecutionStateResponse,
            Map<String, dynamic>
          >(executionState, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'sliProperties':
          pulumi.Input.mapInputValue<
            SliPropertiesResponse,
            Map<String, dynamic>
          >(sliProperties, (value) => value.toMap()),
      'streamingRuleId': streamingRuleId,
      'streamingRuleLastUpdatedTimestamp': streamingRuleLastUpdatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baselineProperties: pulumi.decodeObjectInput(
        map['baselineProperties'],
        BaselinePropertiesResponse.fromMap,
      ),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      destinationAmwAccounts: pulumi.decodeInput(
        map['destinationAmwAccounts'],
        (value) => pulumi.decodeObjectList(value, AmwAccountResponse.fromMap),
      ),
      destinationMetrics: pulumi.decodeInput(
        map['destinationMetrics'],
        (value) => pulumi.decodeObjectList(value, MetricResponse.fromMap),
      ),
      enableAlert: pulumi.decodeInput(map['enableAlert'], pulumi.decodeBool),
      evaluationType: pulumi.decodeInput(
        map['evaluationType'],
        pulumi.decodeString,
      ),
      executionState: pulumi.decodeObjectInput(
        map['executionState'],
        ExecutionStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        (value) => value,
      ),
      sliProperties: pulumi.decodeObjectInput(
        map['sliProperties'],
        SliPropertiesResponse.fromMap,
      ),
      streamingRuleId: pulumi.decodeInput(
        map['streamingRuleId'],
        pulumi.decodeString,
      ),
      streamingRuleLastUpdatedTimestamp: pulumi.decodeInput(
        map['streamingRuleLastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
