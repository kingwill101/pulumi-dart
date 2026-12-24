// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_event_parameter_response.dart';

/// The configuration for mocking of a task during test execution Next available id: 4
class const GoogleCloudIntegrationsV1alphaMockConfigResponse({
  /// Optional. Number of times the given task should fail for failure mock strategy
  required final pulumi.Input<String> failedExecutions,

  /// Mockstrategy defines how the particular task should be mocked during test execution
  required final pulumi.Input<String> mockStrategy,

  /// Optional. List of key-value pairs for specific mock strategy
  required final pulumi.Input<
    List<GoogleCloudIntegrationsV1alphaEventParameterResponse>
  >
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failedExecutions': failedExecutions,
      'mockStrategy': mockStrategy,
      'parameters':
          pulumi.Input.mapInputValue<
            List<GoogleCloudIntegrationsV1alphaEventParameterResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaEventParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failedExecutions: pulumi.decodeInput(
        map['failedExecutions'],
        pulumi.decodeString,
      ),
      mockStrategy: pulumi.decodeInput(
        map['mockStrategy'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaEventParameterResponse.fromMap,
        ),
      ),
    );
  }
}
