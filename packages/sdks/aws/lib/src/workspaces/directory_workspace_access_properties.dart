// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'directory_workspace_access_properties_access_endpoint_config.dart';

class const DirectoryWorkspaceAccessProperties({
  /// Configuration for accessing WorkSpaces through VPC endpoints instead of the public internet. Defined below.
  final pulumi.Input<DirectoryWorkspaceAccessPropertiesAccessEndpointConfig?>?
  accessEndpointConfig,

  /// Whether users can use Android devices to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeAndroid,

  /// Whether users can use Chromebooks to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeChromeos,

  /// Whether users can use iOS devices to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeIos,

  /// Whether users can use Linux clients to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeLinux,

  /// Whether users can use macOS clients to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeOsx,

  /// Whether users can access their WorkSpaces through a web browser.
  final pulumi.Input<String?>? deviceTypeWeb,

  /// Whether users can use Windows clients to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeWindows,

  /// Whether users can use zero client devices to access their WorkSpaces.
  final pulumi.Input<String?>? deviceTypeZeroclient,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpointConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryWorkspaceAccessPropertiesAccessEndpointConfig,
            Map<String, dynamic>
          >(accessEndpointConfig, (value) => value.toMap()),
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

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEndpointConfig: pulumi.decodeOptionalObjectInput(
        map['accessEndpointConfig'],
        DirectoryWorkspaceAccessPropertiesAccessEndpointConfig.fromMap,
      ),
      deviceTypeAndroid: pulumi.decodeOptionalInput(
        map['deviceTypeAndroid'],
        pulumi.decodeString,
      ),
      deviceTypeChromeos: pulumi.decodeOptionalInput(
        map['deviceTypeChromeos'],
        pulumi.decodeString,
      ),
      deviceTypeIos: pulumi.decodeOptionalInput(
        map['deviceTypeIos'],
        pulumi.decodeString,
      ),
      deviceTypeLinux: pulumi.decodeOptionalInput(
        map['deviceTypeLinux'],
        pulumi.decodeString,
      ),
      deviceTypeOsx: pulumi.decodeOptionalInput(
        map['deviceTypeOsx'],
        pulumi.decodeString,
      ),
      deviceTypeWeb: pulumi.decodeOptionalInput(
        map['deviceTypeWeb'],
        pulumi.decodeString,
      ),
      deviceTypeWindows: pulumi.decodeOptionalInput(
        map['deviceTypeWindows'],
        pulumi.decodeString,
      ),
      deviceTypeZeroclient: pulumi.decodeOptionalInput(
        map['deviceTypeZeroclient'],
        pulumi.decodeString,
      ),
    );
  }
}
