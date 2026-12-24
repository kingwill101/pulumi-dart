// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_assertion_assertion_strategy.dart';
import 'google_cloud_integrations_v1alpha_event_parameter.dart';

/// An assertion which will check for a condition over task execution status or an expression for task output variables Next available id: 5
class const GoogleCloudIntegrationsV1alphaAssertion({
  /// The type of assertion to perform.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaAssertionAssertionStrategy?>?
  assertionStrategy,

  /// Optional. Standard filter expression for ASSERT_CONDITION to succeed
  final pulumi.Input<String?>? condition,

  /// Optional. Key-value pair for ASSERT_EQUALS, ASSERT_NOT_EQUALS, ASSERT_CONTAINS to succeed
  final pulumi.Input<GoogleCloudIntegrationsV1alphaEventParameter?>? parameter,

  /// Number of times given task should be retried in case of ASSERT_FAILED_EXECUTION
  final pulumi.Input<int?>? retryCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assertionStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaAssertionAssertionStrategy,
            String
          >(assertionStrategy, (value) => value.wireValue),
      'condition': ?condition,
      'parameter':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaEventParameter,
            Map<String, dynamic>
          >(parameter, (value) => value.toMap()),
      'retryCount': ?retryCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assertionStrategy: pulumi.decodeEnumOptionalInput(
        map['assertionStrategy'],
        GoogleCloudIntegrationsV1alphaAssertionAssertionStrategy.fromValue,
      ),
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      parameter: pulumi.decodeOptionalObjectInput(
        map['parameter'],
        GoogleCloudIntegrationsV1alphaEventParameter.fromMap,
      ),
      retryCount: pulumi.decodeOptionalInput(
        map['retryCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
