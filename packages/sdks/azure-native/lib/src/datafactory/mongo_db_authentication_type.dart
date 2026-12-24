import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to be used to connect to the MongoDB database.
enum MongoDbAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  anonymous("Anonymous");

  static MongoDbAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Anonymous" => .anonymous,
    _ => throw ArgumentError('Unknown MongoDbAuthenticationType value: $value'),
  };
}
