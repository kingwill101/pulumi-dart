import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Type of this user.
enum UserUserTypeAlloydbV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  userTypeUnspecified("USER_TYPE_UNSPECIFIED"),
  alloydbBuiltIn("ALLOYDB_BUILT_IN"),
  alloydbIamUser("ALLOYDB_IAM_USER");

  static UserUserTypeAlloydbV1beta fromValue(String value) => switch (value) {
    "USER_TYPE_UNSPECIFIED" => .userTypeUnspecified,
    "ALLOYDB_BUILT_IN" => .alloydbBuiltIn,
    "ALLOYDB_IAM_USER" => .alloydbIamUser,
    _ => throw ArgumentError('Unknown UserUserTypeAlloydbV1beta value: $value'),
  };
}
