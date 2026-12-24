// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'floorsetting_ai_platform_floor_setting.dart';
import 'floorsetting_filter_config.dart';
import 'floorsetting_floor_setting_metadata.dart';
import 'floorsetting_google_mcp_server_floor_setting.dart';

/// {@template pulumi_modelarmor_floorsetting_floorsetting_args_doc}
/// The set of arguments for Floorsetting.
/// {@endtemplate}
/// {@macro pulumi_modelarmor_floorsetting_floorsetting_args_doc}
class const FloorsettingArgs({
  /// AI Platform floor setting.
  /// Structure is documented below.
  final pulumi.Input<FloorsettingAiPlatformFloorSetting?>?
  aiPlatformFloorSetting,

  /// Floor Settings enforcement status.
  final pulumi.Input<bool?>? enableFloorSettingEnforcement,

  /// Filters configuration.
  /// Structure is documented below.
  required final pulumi.Input<FloorsettingFilterConfig> filterConfig,

  /// Metadata to enable multi language detection via floor setting.
  /// Structure is documented below.
  final pulumi.Input<FloorsettingFloorSettingMetadata?>? floorSettingMetadata,

  /// Google MCP Server floor setting.
  /// Structure is documented below.
  final pulumi.Input<FloorsettingGoogleMcpServerFloorSetting?>?
  googleMcpServerFloorSetting,

  /// List of integrated services for which the floor setting is applicable.
  final pulumi.Input<List<String>?>? integratedServices,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// Will be any one of these:
  /// * `projects/{project}`
  /// * `folders/{folder}`
  /// * `organizations/{organizationId}`
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiPlatformFloorSetting':
          ?pulumi.Input.mapOptionalInputValue<
            FloorsettingAiPlatformFloorSetting,
            Map<String, dynamic>
          >(aiPlatformFloorSetting, (value) => value.toMap()),
      'enableFloorSettingEnforcement': ?enableFloorSettingEnforcement,
      'filterConfig':
          pulumi.Input.mapInputValue<
            FloorsettingFilterConfig,
            Map<String, dynamic>
          >(filterConfig, (value) => value.toMap()),
      'floorSettingMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            FloorsettingFloorSettingMetadata,
            Map<String, dynamic>
          >(floorSettingMetadata, (value) => value.toMap()),
      'googleMcpServerFloorSetting':
          ?pulumi.Input.mapOptionalInputValue<
            FloorsettingGoogleMcpServerFloorSetting,
            Map<String, dynamic>
          >(googleMcpServerFloorSetting, (value) => value.toMap()),
      'integratedServices': ?integratedServices,
      'location': location,
      'parent': parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiPlatformFloorSetting: pulumi.decodeOptionalObjectInput(
        map['aiPlatformFloorSetting'],
        FloorsettingAiPlatformFloorSetting.fromMap,
      ),
      enableFloorSettingEnforcement: pulumi.decodeOptionalInput(
        map['enableFloorSettingEnforcement'],
        pulumi.decodeBool,
      ),
      filterConfig: pulumi.decodeObjectInput(
        map['filterConfig'],
        FloorsettingFilterConfig.fromMap,
      ),
      floorSettingMetadata: pulumi.decodeOptionalObjectInput(
        map['floorSettingMetadata'],
        FloorsettingFloorSettingMetadata.fromMap,
      ),
      googleMcpServerFloorSetting: pulumi.decodeOptionalObjectInput(
        map['googleMcpServerFloorSetting'],
        FloorsettingGoogleMcpServerFloorSetting.fromMap,
      ),
      integratedServices: pulumi.decodeOptionalInput(
        map['integratedServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
    );
  }
}
