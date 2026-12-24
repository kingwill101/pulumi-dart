import 'package:pulumi/pulumi.dart' as pulumi;

/// The version of the policy language that you want to use. As a best practice, use the latest '2012-10-17' version.
enum PolicyDocumentVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resource20121017("2012-10-17"),
  resource20081017("2008-10-17");

  static PolicyDocumentVersion fromValue(String value) => switch (value) {
    "2012-10-17" => .resource20121017,
    "2008-10-17" => .resource20081017,
    _ => throw ArgumentError('Unknown PolicyDocumentVersion value: $value'),
  };
}
