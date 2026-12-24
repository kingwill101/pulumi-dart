import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the database. See https://cloud.google.com/datastore/docs/firestore-or-datastore for information about how to choose.
enum DatabaseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseTypeUnspecified("DATABASE_TYPE_UNSPECIFIED"),
  firestoreNative("FIRESTORE_NATIVE"),
  datastoreMode("DATASTORE_MODE");

  static DatabaseType fromValue(String value) => switch (value) {
    "DATABASE_TYPE_UNSPECIFIED" => .databaseTypeUnspecified,
    "FIRESTORE_NATIVE" => .firestoreNative,
    "DATASTORE_MODE" => .datastoreMode,
    _ => throw ArgumentError('Unknown DatabaseType value: $value'),
  };
}
