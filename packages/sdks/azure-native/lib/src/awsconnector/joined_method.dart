import 'package:pulumi/pulumi.dart' as pulumi;

/// The method by which the account joined the organization.
enum JoinedMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cREATED("CREATED"),
  iNVITED("INVITED");

  static JoinedMethod fromValue(String value) => switch (value) {
    "CREATED" => .cREATED,
    "INVITED" => .iNVITED,
    _ => throw ArgumentError('Unknown JoinedMethod value: $value'),
  };
}
