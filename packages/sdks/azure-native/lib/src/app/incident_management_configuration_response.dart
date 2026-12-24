// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Incident Management Configurations
class const IncidentManagementConfigurationResponse({
  /// The key for the connection
  final pulumi.Input<String?>? connectionKey,

  /// The name of the connection
  final pulumi.Input<String?>? connectionName,

  /// The URL of the connection
  final pulumi.Input<String?>? connectionUrl,

  /// The user for the connection
  final pulumi.Input<String?>? oboUser,

  /// The type of incident management system
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionKey': ?connectionKey,
      'connectionName': ?connectionName,
      'connectionUrl': ?connectionUrl,
      'oboUser': ?oboUser,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionKey: pulumi.decodeOptionalInput(
        map['connectionKey'],
        pulumi.decodeString,
      ),
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      connectionUrl: pulumi.decodeOptionalInput(
        map['connectionUrl'],
        pulumi.decodeString,
      ),
      oboUser: pulumi.decodeOptionalInput(map['oboUser'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
