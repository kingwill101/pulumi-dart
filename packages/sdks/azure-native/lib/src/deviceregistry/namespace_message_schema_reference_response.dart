// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the message schema reference properties.
class const NamespaceMessageSchemaReferenceResponse({
  /// The message schema name.
  required final pulumi.Input<String> schemaName,

  /// The message schema registry namespace.
  required final pulumi.Input<String> schemaRegistryNamespace,

  /// The message schema version.
  required final pulumi.Input<String> schemaVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaName': schemaName,
      'schemaRegistryNamespace': schemaRegistryNamespace,
      'schemaVersion': schemaVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      schemaRegistryNamespace: pulumi.decodeInput(
        map['schemaRegistryNamespace'],
        pulumi.decodeString,
      ),
      schemaVersion: pulumi.decodeInput(
        map['schemaVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
