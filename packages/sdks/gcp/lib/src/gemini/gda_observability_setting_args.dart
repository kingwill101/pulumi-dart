// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gda_observability_setting_conversational_analytics_setting.dart';

/// {@template pulumi_gemini_gda_observability_setting_gda_observability_setting_args_doc}
/// The set of arguments for GdaObservabilitySetting.
/// {@endtemplate}
/// {@macro pulumi_gemini_gda_observability_setting_gda_observability_setting_args_doc}
class const GdaObservabilitySettingArgs({
  /// Message describing Setting for Conversational Analytics.
  /// Structure is documented below.
  final pulumi.Input<GdaObservabilitySettingConversationalAnalyticsSetting?>?
  conversationalAnalyticsSetting,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Id of the Gda Observability Setting.
  required final pulumi.Input<String> gdaObservabilitySettingId,

  /// Labels as key value pairs.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationalAnalyticsSetting':
          ?pulumi.Input.mapOptionalInputValue<
            GdaObservabilitySettingConversationalAnalyticsSetting,
            Map<String, dynamic>
          >(conversationalAnalyticsSetting, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'gdaObservabilitySettingId': gdaObservabilitySettingId,
      'labels': ?labels,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationalAnalyticsSetting: pulumi.decodeOptionalObjectInput(
        map['conversationalAnalyticsSetting'],
        GdaObservabilitySettingConversationalAnalyticsSetting.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      gdaObservabilitySettingId: pulumi.decodeInput(
        map['gdaObservabilitySettingId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
