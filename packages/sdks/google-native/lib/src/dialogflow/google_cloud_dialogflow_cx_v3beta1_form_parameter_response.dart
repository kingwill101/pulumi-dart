// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_advanced_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_form_parameter_fill_behavior_response.dart';

/// Represents a form parameter.
class const GoogleCloudDialogflowCxV3beta1FormParameterResponse({
  /// Hierarchical advanced settings for this parameter. The settings exposed at the lower level overrides the settings exposed at the higher level.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1AdvancedSettingsResponse
  >
  advancedSettings,

  /// The default value of an optional parameter. If the parameter is required, the default value will be ignored.
  required final pulumi.Input<dynamic> defaultValue,

  /// The human-readable name of the parameter, unique within the form.
  required final pulumi.Input<String> displayName,

  /// The entity type of the parameter. Format: `projects/-/locations/-/agents/-/entityTypes/` for system entity types (for example, `projects/-/locations/-/agents/-/entityTypes/sys.date`), or `projects//locations//agents//entityTypes/` for developer entity types.
  required final pulumi.Input<String> entityType,

  /// Defines fill behavior for the parameter.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1FormParameterFillBehaviorResponse
  >
  fillBehavior,

  /// Indicates whether the parameter represents a list of values.
  required final pulumi.Input<bool> isList,

  /// Indicates whether the parameter content should be redacted in log. If redaction is enabled, the parameter content will be replaced by parameter name during logging. Note: the parameter content is subject to redaction if either parameter level redaction or entity type level redaction is enabled.
  required final pulumi.Input<bool> redact,

  /// Indicates whether the parameter is required. Optional parameters will not trigger prompts; however, they are filled if the user specifies them. Required parameters must be filled before form filling concludes.
  required final pulumi.Input<bool> required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSettings':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1AdvancedSettingsResponse,
            Map<String, dynamic>
          >(advancedSettings, (value) => value.toMap()),
      'defaultValue': defaultValue,
      'displayName': displayName,
      'entityType': entityType,
      'fillBehavior':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1FormParameterFillBehaviorResponse,
            Map<String, dynamic>
          >(fillBehavior, (value) => value.toMap()),
      'isList': isList,
      'redact': redact,
      'required': required,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSettings: pulumi.decodeObjectInput(
        map['advancedSettings'],
        GoogleCloudDialogflowCxV3beta1AdvancedSettingsResponse.fromMap,
      ),
      defaultValue: pulumi.decodeInput(map['defaultValue'], (value) => value),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      entityType: pulumi.decodeInput(map['entityType'], pulumi.decodeString),
      fillBehavior: pulumi.decodeObjectInput(
        map['fillBehavior'],
        GoogleCloudDialogflowCxV3beta1FormParameterFillBehaviorResponse.fromMap,
      ),
      isList: pulumi.decodeInput(map['isList'], pulumi.decodeBool),
      redact: pulumi.decodeInput(map['redact'], pulumi.decodeBool),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
    );
  }
}
