// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A specification of the location of and metadata about a database dump from a relational database management system.
class const DatabaseDumpResponseMetastoreV1alpha({
  /// The type of the database.
  required final pulumi.Input<String> databaseType,

  /// A Cloud Storage object or folder URI that specifies the source from which to import metadata. It must begin with gs://.
  required final pulumi.Input<String> gcsUri,

  /// The name of the source database.
  required final pulumi.Input<String> sourceDatabase,

  /// Optional. The type of the database dump. If unspecified, defaults to MYSQL.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseType': databaseType,
      'gcsUri': gcsUri,
      'sourceDatabase': sourceDatabase,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseType: pulumi.decodeInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      gcsUri: pulumi.decodeInput(map['gcsUri'], pulumi.decodeString),
      sourceDatabase: pulumi.decodeInput(
        map['sourceDatabase'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
