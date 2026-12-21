// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'directory_workspace_access_properties_access_endpoint_config.dart';

class DirectoryWorkspaceAccessProperties {
  /// Configuration for accessing WorkSpaces through VPC endpoints instead of the public internet. Defined below.
  final pulumi.Input<DirectoryWorkspaceAccessPropertiesAccessEndpointConfig?>? accessEndpointConfig;
  /// Whether users can use Android devices to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeAndroid;
  /// Whether users can use Chromebooks to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeChromeos;
  /// Whether users can use iOS devices to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeIos;
  /// Whether users can use Linux clients to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeLinux;
  /// Whether users can use macOS clients to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeOsx;
  /// Whether users can access their WorkSpaces through a web browser.
  final pulumi.Input<String?>? deviceTypeWeb;
  /// Whether users can use Windows clients to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeWindows;
  /// Whether users can use zero client devices to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeZeroclient;

  /// Creates a new [DirectoryWorkspaceAccessProperties].
  /// [accessEndpointConfig] Configuration for accessing WorkSpaces through VPC endpoints instead of the public internet. Defined below.
  /// [deviceTypeAndroid] Whether users can use Android devices to access their WorkSpaces.
  /// [deviceTypeChromeos] Whether users can use Chromebooks to access their WorkSpaces.
  /// [deviceTypeIos] Whether users can use iOS devices to access their WorkSpaces.
  /// [deviceTypeLinux] Whether users can use Linux clients to access their WorkSpaces.
  /// [deviceTypeOsx] Whether users can use macOS clients to access their WorkSpaces.
  /// [deviceTypeWeb] Whether users can access their WorkSpaces through a web browser.
  /// [deviceTypeWindows] Whether users can use Windows clients to access their WorkSpaces.
  /// [deviceTypeZeroclient] Whether users can use zero client devices to access their WorkSpaces.
  const DirectoryWorkspaceAccessProperties({
    this.accessEndpointConfig,
    this.deviceTypeAndroid,
    this.deviceTypeChromeos,
    this.deviceTypeIos,
    this.deviceTypeLinux,
    this.deviceTypeOsx,
    this.deviceTypeWeb,
    this.deviceTypeWindows,
    this.deviceTypeZeroclient,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpointConfig': ?pulumi.Input.mapOptionalInputValue<DirectoryWorkspaceAccessPropertiesAccessEndpointConfig, Map<String, dynamic>>(accessEndpointConfig, (value) => value.toMap()),
      'deviceTypeAndroid': ?deviceTypeAndroid,
      'deviceTypeChromeos': ?deviceTypeChromeos,
      'deviceTypeIos': ?deviceTypeIos,
      'deviceTypeLinux': ?deviceTypeLinux,
      'deviceTypeOsx': ?deviceTypeOsx,
      'deviceTypeWeb': ?deviceTypeWeb,
      'deviceTypeWindows': ?deviceTypeWindows,
      'deviceTypeZeroclient': ?deviceTypeZeroclient,
    };
  }

  factory DirectoryWorkspaceAccessProperties.fromMap(Map<String, dynamic> map) {
    return DirectoryWorkspaceAccessProperties(
      accessEndpointConfig: (() { final guardedValue = map['accessEndpointConfig']; if (guardedValue == null) return null; return pulumi.Input.fromValue(DirectoryWorkspaceAccessPropertiesAccessEndpointConfig.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      deviceTypeAndroid: (() { final guardedValue = map['deviceTypeAndroid']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      deviceTypeChromeos: (() { final guardedValue = map['deviceTypeChromeos']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      deviceTypeIos: (() { final guardedValue = map['deviceTypeIos']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      deviceTypeLinux: (() { final guardedValue = map['deviceTypeLinux']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      deviceTypeOsx: (() { final guardedValue = map['deviceTypeOsx']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      deviceTypeWeb: (() { final guardedValue = map['deviceTypeWeb']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      deviceTypeWindows: (() { final guardedValue = map['deviceTypeWindows']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      deviceTypeZeroclient: (() { final guardedValue = map['deviceTypeZeroclient']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
