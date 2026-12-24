// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_audio_processing_config.dart';
import 'app_client_certificate_settings.dart';
import 'app_data_store_settings.dart';
import 'app_default_channel_profile.dart';
import 'app_error_handling_settings.dart';
import 'app_evaluation_metrics_thresholds.dart';
import 'app_language_settings.dart';
import 'app_logging_settings.dart';
import 'app_model_settings.dart';
import 'app_time_zone_settings.dart';
import 'app_variable_declaration.dart';
import 'app_vpc_sc_settings.dart';

/// {@template pulumi_ces_app_app_args_doc}
/// The set of arguments for App.
/// {@endtemplate}
/// {@macro pulumi_ces_app_app_args_doc}
class const AppArgs({
  /// The ID to use for the app, which will become the final component of
  /// the app's resource name. If not provided, a unique ID will be
  /// automatically assigned for the app.
  required final pulumi.Input<String> appId,

  /// Configuration for how the input and output audio should be processed and
  /// delivered.
  /// Structure is documented below.
  final pulumi.Input<AppAudioProcessingConfig?>? audioProcessingConfig,

  /// The default client certificate settings for the app.
  /// Structure is documented below.
  final pulumi.Input<AppClientCertificateSettings?>? clientCertificateSettings,

  /// Data store related settings for the app.
  /// Structure is documented below.
  final pulumi.Input<AppDataStoreSettings?>? dataStoreSettings,

  /// A ChannelProfile configures the agent's behavior for a specific communication
  /// channel, such as web UI or telephony.
  /// Structure is documented below.
  final pulumi.Input<AppDefaultChannelProfile?>? defaultChannelProfile,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Human-readable description of the app.
  final pulumi.Input<String?>? description,

  /// Display name of the app.
  required final pulumi.Input<String> displayName,

  /// Settings to describe how errors should be handled in the app.
  /// Structure is documented below.
  final pulumi.Input<AppErrorHandlingSettings?>? errorHandlingSettings,

  /// Threshold settings for metrics in an Evaluation.
  /// Structure is documented below.
  final pulumi.Input<AppEvaluationMetricsThresholds?>?
  evaluationMetricsThresholds,

  /// Instructions for all the agents in the app.
  /// You can use this instruction to set up a stable identity or personality
  /// across all the agents.
  final pulumi.Input<String?>? globalInstruction,

  /// List of guardrails for the app.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/guardrails/{guardrail}`
  final pulumi.Input<List<String>?>? guardrails,

  /// Language settings of the app.
  /// Structure is documented below.
  final pulumi.Input<AppLanguageSettings?>? languageSettings,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// Indicates whether the app is locked for changes. If the app is locked,
  /// modifications to the app resources will be rejected.
  final pulumi.Input<bool?>? locked,

  /// Settings to describe the logging behaviors for the app.
  /// Structure is documented below.
  final pulumi.Input<AppLoggingSettings?>? loggingSettings,

  /// Metadata about the app. This field can be used to store additional
  /// information relevant to the app's details or intended usages.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Model settings contains various configurations for the LLM model.
  /// Structure is documented below.
  final pulumi.Input<AppModelSettings?>? modelSettings,

  /// Whether the app is pinned in the app list.
  final pulumi.Input<bool?>? pinned,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The root agent is the entry point of the app.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/agents/{agent}`
  final pulumi.Input<String?>? rootAgent,

  /// TimeZone settings of the app.
  /// Structure is documented below.
  final pulumi.Input<AppTimeZoneSettings?>? timeZoneSettings,

  /// The tool execution mode for the app.
  /// See the [API reference](https://docs.cloud.google.com/customer-engagement-ai/conversational-agents/ps/reference/rpc/google.cloud.ces.v1#google.cloud.ces.v1.App.ToolExecutionMode) for more details.
  final pulumi.Input<String?>? toolExecutionMode,

  /// The declarations of the variables.
  /// Structure is documented below.
  final pulumi.Input<List<AppVariableDeclaration>?>? variableDeclarations,

  /// VPC-SC settings for the app.
  /// Structure is documented below.
  final pulumi.Input<AppVpcScSettings?>? vpcScSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'audioProcessingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppAudioProcessingConfig,
            Map<String, dynamic>
          >(audioProcessingConfig, (value) => value.toMap()),
      'clientCertificateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppClientCertificateSettings,
            Map<String, dynamic>
          >(clientCertificateSettings, (value) => value.toMap()),
      'dataStoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppDataStoreSettings,
            Map<String, dynamic>
          >(dataStoreSettings, (value) => value.toMap()),
      'defaultChannelProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AppDefaultChannelProfile,
            Map<String, dynamic>
          >(defaultChannelProfile, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': displayName,
      'errorHandlingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppErrorHandlingSettings,
            Map<String, dynamic>
          >(errorHandlingSettings, (value) => value.toMap()),
      'evaluationMetricsThresholds':
          ?pulumi.Input.mapOptionalInputValue<
            AppEvaluationMetricsThresholds,
            Map<String, dynamic>
          >(evaluationMetricsThresholds, (value) => value.toMap()),
      'globalInstruction': ?globalInstruction,
      'guardrails': ?guardrails,
      'languageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppLanguageSettings,
            Map<String, dynamic>
          >(languageSettings, (value) => value.toMap()),
      'location': location,
      'locked': ?locked,
      'loggingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppLoggingSettings,
            Map<String, dynamic>
          >(loggingSettings, (value) => value.toMap()),
      'metadata': ?metadata,
      'modelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppModelSettings,
            Map<String, dynamic>
          >(modelSettings, (value) => value.toMap()),
      'pinned': ?pinned,
      'project': ?project,
      'rootAgent': ?rootAgent,
      'timeZoneSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppTimeZoneSettings,
            Map<String, dynamic>
          >(timeZoneSettings, (value) => value.toMap()),
      'toolExecutionMode': ?toolExecutionMode,
      'variableDeclarations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVariableDeclaration>,
            List<Map<String, dynamic>>
          >(
            variableDeclarations,
            (value) =>
                pulumi.Input.encodeList<
                  AppVariableDeclaration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcScSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppVpcScSettings,
            Map<String, dynamic>
          >(vpcScSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      audioProcessingConfig: pulumi.decodeOptionalObjectInput(
        map['audioProcessingConfig'],
        AppAudioProcessingConfig.fromMap,
      ),
      clientCertificateSettings: pulumi.decodeOptionalObjectInput(
        map['clientCertificateSettings'],
        AppClientCertificateSettings.fromMap,
      ),
      dataStoreSettings: pulumi.decodeOptionalObjectInput(
        map['dataStoreSettings'],
        AppDataStoreSettings.fromMap,
      ),
      defaultChannelProfile: pulumi.decodeOptionalObjectInput(
        map['defaultChannelProfile'],
        AppDefaultChannelProfile.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      errorHandlingSettings: pulumi.decodeOptionalObjectInput(
        map['errorHandlingSettings'],
        AppErrorHandlingSettings.fromMap,
      ),
      evaluationMetricsThresholds: pulumi.decodeOptionalObjectInput(
        map['evaluationMetricsThresholds'],
        AppEvaluationMetricsThresholds.fromMap,
      ),
      globalInstruction: pulumi.decodeOptionalInput(
        map['globalInstruction'],
        pulumi.decodeString,
      ),
      guardrails: pulumi.decodeOptionalInput(
        map['guardrails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      languageSettings: pulumi.decodeOptionalObjectInput(
        map['languageSettings'],
        AppLanguageSettings.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      locked: pulumi.decodeOptionalInput(map['locked'], pulumi.decodeBool),
      loggingSettings: pulumi.decodeOptionalObjectInput(
        map['loggingSettings'],
        AppLoggingSettings.fromMap,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      modelSettings: pulumi.decodeOptionalObjectInput(
        map['modelSettings'],
        AppModelSettings.fromMap,
      ),
      pinned: pulumi.decodeOptionalInput(map['pinned'], pulumi.decodeBool),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rootAgent: pulumi.decodeOptionalInput(
        map['rootAgent'],
        pulumi.decodeString,
      ),
      timeZoneSettings: pulumi.decodeOptionalObjectInput(
        map['timeZoneSettings'],
        AppTimeZoneSettings.fromMap,
      ),
      toolExecutionMode: pulumi.decodeOptionalInput(
        map['toolExecutionMode'],
        pulumi.decodeString,
      ),
      variableDeclarations: pulumi.decodeOptionalInput(
        map['variableDeclarations'],
        (value) =>
            pulumi.decodeObjectList(value, AppVariableDeclaration.fromMap),
      ),
      vpcScSettings: pulumi.decodeOptionalObjectInput(
        map['vpcScSettings'],
        AppVpcScSettings.fromMap,
      ),
    );
  }
}
