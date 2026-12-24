// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_active_directory_config.dart';

/// Directory Services configuration for Kerberos-based authentication.
class const DirectoryServicesConfig({
  /// Configuration for Managed Service for Microsoft Active Directory.
  final pulumi.Input<ManagedActiveDirectoryConfig?>? managedActiveDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedActiveDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedActiveDirectoryConfig,
            Map<String, dynamic>
          >(managedActiveDirectory, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedActiveDirectory: pulumi.decodeOptionalObjectInput(
        map['managedActiveDirectory'],
        ManagedActiveDirectoryConfig.fromMap,
      ),
    );
  }
}
