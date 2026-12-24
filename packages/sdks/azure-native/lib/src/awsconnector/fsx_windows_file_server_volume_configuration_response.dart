// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fsx_authorization_config_response.dart';

/// Definition of FSxWindowsFileServerVolumeConfiguration
class const FSxWindowsFileServerVolumeConfigurationResponse({
  /// The authorization configuration details for the Amazon FSx for Windows File Server file system.
  final pulumi.Input<FSxAuthorizationConfigResponse?>? authorizationConfig,

  /// The Amazon FSx for Windows File Server file system ID to use.
  final pulumi.Input<String?>? fileSystemId,

  /// The directory within the Amazon FSx for Windows File Server file system to mount as the root directory inside the host.
  final pulumi.Input<String?>? rootDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FSxAuthorizationConfigResponse,
            Map<String, dynamic>
          >(authorizationConfig, (value) => value.toMap()),
      'fileSystemId': ?fileSystemId,
      'rootDirectory': ?rootDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationConfig: pulumi.decodeOptionalObjectInput(
        map['authorizationConfig'],
        FSxAuthorizationConfigResponse.fromMap,
      ),
      fileSystemId: pulumi.decodeOptionalInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      rootDirectory: pulumi.decodeOptionalInput(
        map['rootDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
