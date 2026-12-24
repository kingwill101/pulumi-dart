// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_event_parameter_response.dart';

/// An assertion which will check for a condition over task execution status or an expression for task output variables Next available id: 5
class const GoogleCloudIntegrationsV1alphaAssertionResponse({
  /// The type of assertion to perform.
  required final pulumi.Input<String> assertionStrategy,

  /// Optional. Standard filter expression for ASSERT_CONDITION to succeed
  required final pulumi.Input<String> condition,

  /// Optional. Key-value pair for ASSERT_EQUALS, ASSERT_NOT_EQUALS, ASSERT_CONTAINS to succeed
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaEventParameterResponse
  >
  parameter,

  /// Number of times given task should be retried in case of ASSERT_FAILED_EXECUTION
  required final pulumi.Input<int> retryCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assertionStrategy': assertionStrategy,
      'condition': condition,
      'parameter':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaEventParameterResponse,
            Map<String, dynamic>
          >(parameter, (value) => value.toMap()),
      'retryCount': retryCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assertionStrategy: pulumi.decodeInput(
        map['assertionStrategy'],
        pulumi.decodeString,
      ),
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      parameter: pulumi.decodeObjectInput(
        map['parameter'],
        GoogleCloudIntegrationsV1alphaEventParameterResponse.fromMap,
      ),
      retryCount: pulumi.decodeInput(map['retryCount'], pulumi.decodeInt),
    );
  }
}
