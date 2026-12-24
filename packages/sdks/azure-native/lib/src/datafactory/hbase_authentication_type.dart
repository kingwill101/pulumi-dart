import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication mechanism to use to connect to the HBase server.
enum HBaseAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anonymous("Anonymous"),
  basic("Basic");

  static HBaseAuthenticationType fromValue(String value) => switch (value) {
    "Anonymous" => .anonymous,
    "Basic" => .basic,
    _ => throw ArgumentError('Unknown HBaseAuthenticationType value: $value'),
  };
}
