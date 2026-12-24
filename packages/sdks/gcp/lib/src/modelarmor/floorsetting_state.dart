// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'floorsetting_ai_platform_floor_setting.dart';
import 'floorsetting_filter_config.dart';
import 'floorsetting_floor_setting_metadata.dart';
import 'floorsetting_google_mcp_server_floor_setting.dart';

/// Input properties used for looking up and filtering Floorsetting resources.
class const FloorsettingState({
  /// AI Platform floor setting.
  /// Structure is documented below.
  final pulumi.Input<FloorsettingAiPlatformFloorSetting?>?
  aiPlatformFloorSetting,

  /// [Output only] Create timestamp
  final pulumi.Input<String?>? createTime,

  /// Floor Settings enforcement status.
  final pulumi.Input<bool?>? enableFloorSettingEnforcement,

  /// Filters configuration.
  /// Structure is documented below.
  final pulumi.Input<FloorsettingFilterConfig?>? filterConfig,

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
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name.
  final pulumi.Input<String?>? name,

  /// Will be any one of these:
  /// * `projects/{project}`
  /// * `folders/{folder}`
  /// * `organizations/{organizationId}`
  final pulumi.Input<String?>? parent,

  /// [Output only] Update timestamp
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiPlatformFloorSetting':
          ?pulumi.Input.mapOptionalInputValue<
            FloorsettingAiPlatformFloorSetting,
            Map<String, dynamic>
          >(aiPlatformFloorSetting, (value) => value.toMap()),
      'createTime': ?createTime,
      'enableFloorSettingEnforcement': ?enableFloorSettingEnforcement,
      'filterConfig':
          ?pulumi.Input.mapOptionalInputValue<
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
      'location': ?location,
      'name': ?name,
      'parent': ?parent,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiPlatformFloorSetting: pulumi.decodeOptionalObjectInput(
        map['aiPlatformFloorSetting'],
        FloorsettingAiPlatformFloorSetting.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      enableFloorSettingEnforcement: pulumi.decodeOptionalInput(
        map['enableFloorSettingEnforcement'],
        pulumi.decodeBool,
      ),
      filterConfig: pulumi.decodeOptionalObjectInput(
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
