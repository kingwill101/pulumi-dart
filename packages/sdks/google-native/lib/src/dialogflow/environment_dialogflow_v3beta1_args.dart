// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_environment_test_cases_config.dart';
import 'google_cloud_dialogflow_cx_v3beta1_environment_version_config.dart';
import 'google_cloud_dialogflow_cx_v3beta1_environment_webhook_config.dart';

/// {@template pulumi_dialogflow_v3beta1_environment_dialogflow_v3beta1_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v3beta1_environment_dialogflow_v3beta1_args_doc}
class const EnvironmentDialogflowV3beta1Args({
  required final pulumi.Input<String> agentId,

  /// The human-readable description of the environment. The maximum length is 500 characters. If exceeded, the request is rejected.
  final pulumi.Input<String?>? description,

  /// The human-readable name of the environment (unique in an agent). Limit of 64 characters.
  required final pulumi.Input<String> displayName,
  final pulumi.Input<String?>? location,

  /// The name of the environment. Format: `projects//locations//agents//environments/`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The test cases config for continuous tests of this environment.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1EnvironmentTestCasesConfig?>?
  testCasesConfig,

  /// A list of configurations for flow versions. You should include version configs for all flows that are reachable from `Start Flow` in the agent. Otherwise, an error will be returned.
  final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1EnvironmentVersionConfig>?
  >?
  versionConfigs,

  /// The webhook configuration for this environment.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1EnvironmentWebhookConfig?>?
  webhookConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'description': ?description,
      'displayName': displayName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'testCasesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1EnvironmentTestCasesConfig,
            Map<String, dynamic>
          >(testCasesConfig, (value) => value.toMap()),
      'versionConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3beta1EnvironmentVersionConfig>,
            List<Map<String, dynamic>>
          >(
            versionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1EnvironmentVersionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webhookConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1EnvironmentWebhookConfig,
            Map<String, dynamic>
          >(webhookConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      testCasesConfig: pulumi.decodeOptionalObjectInput(
        map['testCasesConfig'],
        GoogleCloudDialogflowCxV3beta1EnvironmentTestCasesConfig.fromMap,
      ),
      versionConfigs: pulumi.decodeOptionalInput(
        map['versionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1EnvironmentVersionConfig.fromMap,
        ),
      ),
      webhookConfig: pulumi.decodeOptionalObjectInput(
        map['webhookConfig'],
        GoogleCloudDialogflowCxV3beta1EnvironmentWebhookConfig.fromMap,
      ),
    );
  }
}
