// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_active_directory_config_response.dart';

/// Directory Services configuration for Kerberos-based authentication.
class const DirectoryServicesConfigResponse({
  /// Configuration for Managed Service for Microsoft Active Directory.
  required final pulumi.Input<ManagedActiveDirectoryConfigResponse>
  managedActiveDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedActiveDirectory':
          pulumi.Input.mapInputValue<
            ManagedActiveDirectoryConfigResponse,
            Map<String, dynamic>
          >(managedActiveDirectory, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedActiveDirectory: pulumi.decodeObjectInput(
        map['managedActiveDirectory'],
        ManagedActiveDirectoryConfigResponse.fromMap,
      ),
    );
  }
}
