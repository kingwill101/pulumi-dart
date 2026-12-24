// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_environment_test_cases_config_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_environment_version_config_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_environment_webhook_config_response.dart';

/// Result data returned by getEnvironment.
class const GetEnvironmentDialogflowV3beta1Result({
  /// The human-readable description of the environment. The maximum length is 500 characters. If exceeded, the request is rejected.
  final String? description,

  /// The human-readable name of the environment (unique in an agent). Limit of 64 characters.
  final String? displayName,

  /// The name of the environment. Format: `projects//locations//agents//environments/`.
  final String? name,

  /// The test cases config for continuous tests of this environment.
  final GoogleCloudDialogflowCxV3beta1EnvironmentTestCasesConfigResponse?
  testCasesConfig,

  /// Update time of this environment.
  final String? updateTime,

  /// A list of configurations for flow versions. You should include version configs for all flows that are reachable from `Start Flow` in the agent. Otherwise, an error will be returned.
  final List<GoogleCloudDialogflowCxV3beta1EnvironmentVersionConfigResponse>?
  versionConfigs,

  /// The webhook configuration for this environment.
  final GoogleCloudDialogflowCxV3beta1EnvironmentWebhookConfigResponse?
  webhookConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'testCasesConfig': ?testCasesConfig?.toMap(),
      'updateTime': ?updateTime,
      'versionConfigs': ?switch (versionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowCxV3beta1EnvironmentVersionConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'webhookConfig': ?webhookConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      testCasesConfig: pulumi.decodeNullableObject(
        map['testCasesConfig'],
        GoogleCloudDialogflowCxV3beta1EnvironmentTestCasesConfigResponse
            .fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      versionConfigs: pulumi.decodeOptional(
        map['versionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1EnvironmentVersionConfigResponse
              .fromMap,
        ),
      ),
      webhookConfig: pulumi.decodeNullableObject(
        map['webhookConfig'],
        GoogleCloudDialogflowCxV3beta1EnvironmentWebhookConfigResponse.fromMap,
      ),
    );
  }
}
