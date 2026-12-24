import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the Cloud Firestore or Cloud Datastore database associated with this application.
enum AppDatabaseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseTypeUnspecified("DATABASE_TYPE_UNSPECIFIED"),
  cloudDatastore("CLOUD_DATASTORE"),
  cloudFirestore("CLOUD_FIRESTORE"),
  cloudDatastoreCompatibility("CLOUD_DATASTORE_COMPATIBILITY");

  static AppDatabaseType fromValue(String value) => switch (value) {
    "DATABASE_TYPE_UNSPECIFIED" => .databaseTypeUnspecified,
    "CLOUD_DATASTORE" => .cloudDatastore,
    "CLOUD_FIRESTORE" => .cloudFirestore,
    "CLOUD_DATASTORE_COMPATIBILITY" => .cloudDatastoreCompatibility,
    _ => throw ArgumentError('Unknown AppDatabaseType value: $value'),
  };
}
