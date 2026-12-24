// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a properties of a cluster that is part of a migration.
class const MigrationClusterPropertiesResponse({
  /// The public data ingestion URL of the cluster.
  required final pulumi.Input<String> dataIngestionUri,

  /// The resource ID of the cluster.
  required final pulumi.Input<String> id,

  /// The role of the cluster in the migration process.
  required final pulumi.Input<String> role,

  /// The public URL of the cluster.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataIngestionUri': dataIngestionUri,
      'id': id,
      'role': role,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataIngestionUri: pulumi.decodeInput(
        map['dataIngestionUri'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
