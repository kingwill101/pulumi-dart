// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_advanced_settings.dart';
import 'google_cloud_dialogflow_cx_v3beta1_form_parameter_fill_behavior.dart';

/// Represents a form parameter.
class const GoogleCloudDialogflowCxV3beta1FormParameter({
  /// Hierarchical advanced settings for this parameter. The settings exposed at the lower level overrides the settings exposed at the higher level.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1AdvancedSettings?>?
  advancedSettings,

  /// The default value of an optional parameter. If the parameter is required, the default value will be ignored.
  final pulumi.Input<dynamic>? defaultValue,

  /// The human-readable name of the parameter, unique within the form.
  required final pulumi.Input<String> displayName,

  /// The entity type of the parameter. Format: `projects/-/locations/-/agents/-/entityTypes/` for system entity types (for example, `projects/-/locations/-/agents/-/entityTypes/sys.date`), or `projects//locations//agents//entityTypes/` for developer entity types.
  required final pulumi.Input<String> entityType,

  /// Defines fill behavior for the parameter.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1FormParameterFillBehavior
  >
  fillBehavior,

  /// Indicates whether the parameter represents a list of values.
  final pulumi.Input<bool?>? isList,

  /// Indicates whether the parameter content should be redacted in log. If redaction is enabled, the parameter content will be replaced by parameter name during logging. Note: the parameter content is subject to redaction if either parameter level redaction or entity type level redaction is enabled.
  final pulumi.Input<bool?>? redact,

  /// Indicates whether the parameter is required. Optional parameters will not trigger prompts; however, they are filled if the user specifies them. Required parameters must be filled before form filling concludes.
  final pulumi.Input<bool?>? required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1AdvancedSettings,
            Map<String, dynamic>
          >(advancedSettings, (value) => value.toMap()),
      'defaultValue': ?defaultValue,
      'displayName': displayName,
      'entityType': entityType,
      'fillBehavior':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1FormParameterFillBehavior,
            Map<String, dynamic>
          >(fillBehavior, (value) => value.toMap()),
      'isList': ?isList,
      'redact': ?redact,
      'required': ?required,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSettings: pulumi.decodeOptionalObjectInput(
        map['advancedSettings'],
        GoogleCloudDialogflowCxV3beta1AdvancedSettings.fromMap,
      ),
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        (value) => value,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      entityType: pulumi.decodeInput(map['entityType'], pulumi.decodeString),
      fillBehavior: pulumi.decodeObjectInput(
        map['fillBehavior'],
        GoogleCloudDialogflowCxV3beta1FormParameterFillBehavior.fromMap,
      ),
      isList: pulumi.decodeOptionalInput(map['isList'], pulumi.decodeBool),
      redact: pulumi.decodeOptionalInput(map['redact'], pulumi.decodeBool),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
    );
  }
}
