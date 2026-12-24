// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_default_action.dart';
import 'prevention_content_policy_error.dart';
import 'prevention_content_policy_failed_to_scan_supported_file_type.dart';
import 'prevention_content_policy_input_too_large.dart';
import 'prevention_content_policy_inspect_config.dart';
import 'prevention_content_policy_logging_config.dart';
import 'prevention_content_policy_rule.dart';
import 'prevention_content_policy_unsupported_file_type.dart';

/// Input properties used for looking up and filtering PreventionContentPolicy resources.
class const PreventionContentPolicyState({
  /// Output only. The creation timestamp of a ContentPolicy.
  final pulumi.Input<String?>? createTime,

  /// Action to take if the content is scanned and no rules match. Defaults to returning an ALLOW verdict if not set.
  /// Structure is documented below.
  final pulumi.Input<PreventionContentPolicyDefaultAction?>? defaultAction,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Display name (max 63 chars).
  final pulumi.Input<String?>? displayName,

  /// Output only. A stream of errors encountered when the policy was applied. Output only field. Will return the last 100 errors.
  /// Structure is documented below.
  final pulumi.Input<List<PreventionContentPolicyError>?>? errors,

  /// Action to take if the content is a supported file type and size but fails to be scanned, for example because the file is encrypted or corrupted.
  /// Structure is documented below.
  final pulumi.Input<PreventionContentPolicyFailedToScanSupportedFileType?>?
  failedToScanSupportedFileType,

  /// Action to take if the content is a supported file type but is too large to be scanned.
  /// Structure is documented below.
  final pulumi.Input<PreventionContentPolicyInputTooLarge?>? inputTooLarge,

  /// InspectConfig to use to produce findings.
  /// Structure is documented below.
  final pulumi.Input<PreventionContentPolicyInspectConfig?>? inspectConfig,

  /// Log the actions taken by the content policy to external systems.
  /// Structure is documented below.
  final pulumi.Input<List<PreventionContentPolicyLoggingConfig>?>?
  loggingConfigs,

  /// The resource name of the content policy. Set by the server.
  final pulumi.Input<String?>? name,

  /// The parent of the content policy in any of the following formats:
  /// * `projects/{{project}}/locations/{{location}}`
  final pulumi.Input<String?>? parent,

  /// Policies to apply, based on the findings returned by inspection. The first rule to match applies.
  /// Structure is documented below.
  final pulumi.Input<List<PreventionContentPolicyRule>?>? rules,

  /// Action to take if the content is an unsupported file type.
  /// Structure is documented below.
  final pulumi.Input<PreventionContentPolicyUnsupportedFileType?>?
  unsupportedFileType,

  /// Output only. The last update timestamp of a ContentPolicy.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'defaultAction':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyDefaultAction,
            Map<String, dynamic>
          >(defaultAction, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionContentPolicyError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionContentPolicyError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failedToScanSupportedFileType':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyFailedToScanSupportedFileType,
            Map<String, dynamic>
          >(failedToScanSupportedFileType, (value) => value.toMap()),
      'inputTooLarge':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyInputTooLarge,
            Map<String, dynamic>
          >(inputTooLarge, (value) => value.toMap()),
      'inspectConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyInspectConfig,
            Map<String, dynamic>
          >(inspectConfig, (value) => value.toMap()),
      'loggingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionContentPolicyLoggingConfig>,
            List<Map<String, dynamic>>
          >(
            loggingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionContentPolicyLoggingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'parent': ?parent,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionContentPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionContentPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'unsupportedFileType':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyUnsupportedFileType,
            Map<String, dynamic>
          >(unsupportedFileType, (value) => value.toMap()),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      defaultAction: pulumi.decodeOptionalObjectInput(
        map['defaultAction'],
        PreventionContentPolicyDefaultAction.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionContentPolicyError.fromMap,
        ),
      ),
      failedToScanSupportedFileType: pulumi.decodeOptionalObjectInput(
        map['failedToScanSupportedFileType'],
        PreventionContentPolicyFailedToScanSupportedFileType.fromMap,
      ),
      inputTooLarge: pulumi.decodeOptionalObjectInput(
        map['inputTooLarge'],
        PreventionContentPolicyInputTooLarge.fromMap,
      ),
      inspectConfig: pulumi.decodeOptionalObjectInput(
        map['inspectConfig'],
        PreventionContentPolicyInspectConfig.fromMap,
      ),
      loggingConfigs: pulumi.decodeOptionalInput(
        map['loggingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionContentPolicyLoggingConfig.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, PreventionContentPolicyRule.fromMap),
      ),
      unsupportedFileType: pulumi.decodeOptionalObjectInput(
        map['unsupportedFileType'],
        PreventionContentPolicyUnsupportedFileType.fromMap,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
