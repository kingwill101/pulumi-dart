// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_directory_workspace_access_property_access_endpoint_config.dart';

class GetDirectoryWorkspaceAccessProperty {
  /// Configuration for accessing WorkSpaces through VPC endpoints instead of the public internet.
  final pulumi.Input<List<GetDirectoryWorkspaceAccessPropertyAccessEndpointConfig>> accessEndpointConfigs;
  /// Whether users can use Android devices to access their WorkSpaces.
  final pulumi.Input<String> deviceTypeAndroid;
  /// Whether users can use Chromebooks to access their WorkSpaces.
  final pulumi.Input<String> deviceTypeChromeos;
  /// Whether users can use iOS devices to access their WorkSpaces.
  final pulumi.Input<String> deviceTypeIos;
  /// Whether users can use Linux clients to access their WorkSpaces.
  final pulumi.Input<String> deviceTypeLinux;
  /// Whether users can use macOS clients to access their WorkSpaces.
  final pulumi.Input<String> deviceTypeOsx;
  /// Whether users can access their WorkSpaces through a web browser.
  final pulumi.Input<String> deviceTypeWeb;
  /// Whether users can use Windows clients to access their WorkSpaces.
  final pulumi.Input<String> deviceTypeWindows;
  /// Whether users can use zero client devices to access their WorkSpaces.
  final pulumi.Input<String> deviceTypeZeroclient;

  /// Creates a new [GetDirectoryWorkspaceAccessProperty].
  /// [accessEndpointConfigs] Configuration for accessing WorkSpaces through VPC endpoints instead of the public internet.
  /// [deviceTypeAndroid] Whether users can use Android devices to access their WorkSpaces.
  /// [deviceTypeChromeos] Whether users can use Chromebooks to access their WorkSpaces.
  /// [deviceTypeIos] Whether users can use iOS devices to access their WorkSpaces.
  /// [deviceTypeLinux] Whether users can use Linux clients to access their WorkSpaces.
  /// [deviceTypeOsx] Whether users can use macOS clients to access their WorkSpaces.
  /// [deviceTypeWeb] Whether users can access their WorkSpaces through a web browser.
  /// [deviceTypeWindows] Whether users can use Windows clients to access their WorkSpaces.
  /// [deviceTypeZeroclient] Whether users can use zero client devices to access their WorkSpaces.
  const GetDirectoryWorkspaceAccessProperty({
    required this.accessEndpointConfigs,
    required this.deviceTypeAndroid,
    required this.deviceTypeChromeos,
    required this.deviceTypeIos,
    required this.deviceTypeLinux,
    required this.deviceTypeOsx,
    required this.deviceTypeWeb,
    required this.deviceTypeWindows,
    required this.deviceTypeZeroclient,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpointConfigs': pulumi.Input.mapInputValue<List<GetDirectoryWorkspaceAccessPropertyAccessEndpointConfig>, List<Map<String, dynamic>>>(accessEndpointConfigs, (value) => pulumi.Input.encodeList<GetDirectoryWorkspaceAccessPropertyAccessEndpointConfig, Map<String, dynamic>>(value, (value) => value.toMap())),
      'deviceTypeAndroid': deviceTypeAndroid,
      'deviceTypeChromeos': deviceTypeChromeos,
      'deviceTypeIos': deviceTypeIos,
      'deviceTypeLinux': deviceTypeLinux,
      'deviceTypeOsx': deviceTypeOsx,
      'deviceTypeWeb': deviceTypeWeb,
      'deviceTypeWindows': deviceTypeWindows,
      'deviceTypeZeroclient': deviceTypeZeroclient,
    };
  }

  factory GetDirectoryWorkspaceAccessProperty.fromMap(Map<String, dynamic> map) {
    return GetDirectoryWorkspaceAccessProperty(
      accessEndpointConfigs: pulumi.Input.fromValue(pulumi.Input.decodeList<GetDirectoryWorkspaceAccessPropertyAccessEndpointConfig>(map['accessEndpointConfigs']!, (value) => GetDirectoryWorkspaceAccessPropertyAccessEndpointConfig.fromMap((value as Map).cast<String, dynamic>()))),
      deviceTypeAndroid: pulumi.Input.fromValue(map['deviceTypeAndroid'] as String),
      deviceTypeChromeos: pulumi.Input.fromValue(map['deviceTypeChromeos'] as String),
      deviceTypeIos: pulumi.Input.fromValue(map['deviceTypeIos'] as String),
      deviceTypeLinux: pulumi.Input.fromValue(map['deviceTypeLinux'] as String),
      deviceTypeOsx: pulumi.Input.fromValue(map['deviceTypeOsx'] as String),
      deviceTypeWeb: pulumi.Input.fromValue(map['deviceTypeWeb'] as String),
      deviceTypeWindows: pulumi.Input.fromValue(map['deviceTypeWindows'] as String),
      deviceTypeZeroclient: pulumi.Input.fromValue(map['deviceTypeZeroclient'] as String),
    );
  }
}
