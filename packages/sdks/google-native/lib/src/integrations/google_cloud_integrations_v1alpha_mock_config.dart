// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_event_parameter.dart';
import 'google_cloud_integrations_v1alpha_mock_config_mock_strategy.dart';

/// The configuration for mocking of a task during test execution Next available id: 4
class const GoogleCloudIntegrationsV1alphaMockConfig({
  /// Optional. Number of times the given task should fail for failure mock strategy
  final pulumi.Input<String?>? failedExecutions,

  /// Mockstrategy defines how the particular task should be mocked during test execution
  final pulumi.Input<GoogleCloudIntegrationsV1alphaMockConfigMockStrategy?>?
  mockStrategy,

  /// Optional. List of key-value pairs for specific mock strategy
  final pulumi.Input<List<GoogleCloudIntegrationsV1alphaEventParameter>?>?
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failedExecutions': ?failedExecutions,
      'mockStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaMockConfigMockStrategy,
            String
          >(mockStrategy, (value) => value.wireValue),
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudIntegrationsV1alphaEventParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaEventParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failedExecutions: pulumi.decodeOptionalInput(
        map['failedExecutions'],
        pulumi.decodeString,
      ),
      mockStrategy: pulumi.decodeEnumOptionalInput(
        map['mockStrategy'],
        GoogleCloudIntegrationsV1alphaMockConfigMockStrategy.fromValue,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaEventParameter.fromMap,
        ),
      ),
    );
  }
}
