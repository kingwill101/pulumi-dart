// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_directory_workspace_access_property_access_endpoint_config.dart';

class const GetDirectoryWorkspaceAccessProperty({
  /// Configuration for accessing WorkSpaces through VPC endpoints instead of the public internet.
  required final pulumi.Input<
    List<GetDirectoryWorkspaceAccessPropertyAccessEndpointConfig>
  >
  accessEndpointConfigs,

  /// Whether users can use Android devices to access their WorkSpaces.
  required final pulumi.Input<String> deviceTypeAndroid,

  /// Whether users can use Chromebooks to access their WorkSpaces.
  required final pulumi.Input<String> deviceTypeChromeos,

  /// Whether users can use iOS devices to access their WorkSpaces.
  required final pulumi.Input<String> deviceTypeIos,

  /// Whether users can use Linux clients to access their WorkSpaces.
  required final pulumi.Input<String> deviceTypeLinux,

  /// Whether users can use macOS clients to access their WorkSpaces.
  required final pulumi.Input<String> deviceTypeOsx,

  /// Whether users can access their WorkSpaces through a web browser.
  required final pulumi.Input<String> deviceTypeWeb,

  /// Whether users can use Windows clients to access their WorkSpaces.
  required final pulumi.Input<String> deviceTypeWindows,

  /// Whether users can use zero client devices to access their WorkSpaces.
  required final pulumi.Input<String> deviceTypeZeroclient,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpointConfigs':
          pulumi.Input.mapInputValue<
            List<GetDirectoryWorkspaceAccessPropertyAccessEndpointConfig>,
            List<Map<String, dynamic>>
          >(
            accessEndpointConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDirectoryWorkspaceAccessPropertyAccessEndpointConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEndpointConfigs: pulumi.decodeInput(
        map['accessEndpointConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDirectoryWorkspaceAccessPropertyAccessEndpointConfig.fromMap,
        ),
      ),
      deviceTypeAndroid: pulumi.decodeInput(
        map['deviceTypeAndroid'],
        pulumi.decodeString,
      ),
      deviceTypeChromeos: pulumi.decodeInput(
        map['deviceTypeChromeos'],
        pulumi.decodeString,
      ),
      deviceTypeIos: pulumi.decodeInput(
        map['deviceTypeIos'],
        pulumi.decodeString,
      ),
      deviceTypeLinux: pulumi.decodeInput(
        map['deviceTypeLinux'],
        pulumi.decodeString,
      ),
      deviceTypeOsx: pulumi.decodeInput(
        map['deviceTypeOsx'],
        pulumi.decodeString,
      ),
      deviceTypeWeb: pulumi.decodeInput(
        map['deviceTypeWeb'],
        pulumi.decodeString,
      ),
      deviceTypeWindows: pulumi.decodeInput(
        map['deviceTypeWindows'],
        pulumi.decodeString,
      ),
      deviceTypeZeroclient: pulumi.decodeInput(
        map['deviceTypeZeroclient'],
        pulumi.decodeString,
      ),
    );
  }
}
