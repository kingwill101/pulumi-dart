// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Server properties for MySQL type source
class const ServerPropertiesResponse({
  /// Number of databases in the server
  required final pulumi.Input<int> serverDatabaseCount,

  /// Edition of the database server
  required final pulumi.Input<String> serverEdition,

  /// Name of the server
  required final pulumi.Input<String> serverName,

  /// Version of the operating system
  required final pulumi.Input<String> serverOperatingSystemVersion,

  /// Name of the server platform
  required final pulumi.Input<String> serverPlatform,

  /// Version of the database server
  required final pulumi.Input<String> serverVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serverDatabaseCount': serverDatabaseCount,
      'serverEdition': serverEdition,
      'serverName': serverName,
      'serverOperatingSystemVersion': serverOperatingSystemVersion,
      'serverPlatform': serverPlatform,
      'serverVersion': serverVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverDatabaseCount: pulumi.decodeInput(
        map['serverDatabaseCount'],
        pulumi.decodeInt,
      ),
      serverEdition: pulumi.decodeInput(
        map['serverEdition'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      serverOperatingSystemVersion: pulumi.decodeInput(
        map['serverOperatingSystemVersion'],
        pulumi.decodeString,
      ),
      serverPlatform: pulumi.decodeInput(
        map['serverPlatform'],
        pulumi.decodeString,
      ),
      serverVersion: pulumi.decodeInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
