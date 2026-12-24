// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_directory_properties_response.dart';

/// Settings for Azure Files identity based authentication.
class const AzureFilesIdentityBasedAuthenticationResponse({
  /// Required if directoryServiceOptions are AD, optional if they are AADKERB.
  final pulumi.Input<ActiveDirectoryPropertiesResponse?>?
  activeDirectoryProperties,

  /// Default share permission for users using Kerberos authentication if RBAC role is not assigned.
  final pulumi.Input<String?>? defaultSharePermission,

  /// Indicates the directory service used. Note that this enum may be extended in the future.
  required final pulumi.Input<String> directoryServiceOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ActiveDirectoryPropertiesResponse,
            Map<String, dynamic>
          >(activeDirectoryProperties, (value) => value.toMap()),
      'defaultSharePermission': ?defaultSharePermission,
      'directoryServiceOptions': directoryServiceOptions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryProperties: pulumi.decodeOptionalObjectInput(
        map['activeDirectoryProperties'],
        ActiveDirectoryPropertiesResponse.fromMap,
      ),
      defaultSharePermission: pulumi.decodeOptionalInput(
        map['defaultSharePermission'],
        pulumi.decodeString,
      ),
      directoryServiceOptions: pulumi.decodeInput(
        map['directoryServiceOptions'],
        pulumi.decodeString,
      ),
    );
  }
}
