// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_directory_properties.dart';

/// Settings for Azure Files identity based authentication.
class const AzureFilesIdentityBasedAuthentication({
  /// Required if directoryServiceOptions are AD, optional if they are AADKERB.
  final pulumi.Input<ActiveDirectoryProperties?>? activeDirectoryProperties,

  /// Default share permission for users using Kerberos authentication if RBAC role is not assigned.
  final pulumi.Input<dynamic>? defaultSharePermission,

  /// Indicates the directory service used. Note that this enum may be extended in the future.
  required final pulumi.Input<dynamic> directoryServiceOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ActiveDirectoryProperties,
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
        ActiveDirectoryProperties.fromMap,
      ),
      defaultSharePermission: pulumi.decodeOptionalInput(
        map['defaultSharePermission'],
        (value) => value,
      ),
      directoryServiceOptions: pulumi.decodeInput(
        map['directoryServiceOptions'],
        (value) => value,
      ),
    );
  }
}
