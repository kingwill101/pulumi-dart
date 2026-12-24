import 'package:pulumi/pulumi.dart' as pulumi;

/// The user type. It determines the method to authenticate the user during login. The default is the database's built-in user type.
enum UserTypeSqladminV1beta4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  builtIn("BUILT_IN"),
  cloudIamUser("CLOUD_IAM_USER"),
  cloudIamServiceAccount("CLOUD_IAM_SERVICE_ACCOUNT"),
  cloudIamGroup("CLOUD_IAM_GROUP"),
  cloudIamGroupUser("CLOUD_IAM_GROUP_USER"),
  cloudIamGroupServiceAccount("CLOUD_IAM_GROUP_SERVICE_ACCOUNT");

  static UserTypeSqladminV1beta4 fromValue(String value) => switch (value) {
    "BUILT_IN" => .builtIn,
    "CLOUD_IAM_USER" => .cloudIamUser,
    "CLOUD_IAM_SERVICE_ACCOUNT" => .cloudIamServiceAccount,
    "CLOUD_IAM_GROUP" => .cloudIamGroup,
    "CLOUD_IAM_GROUP_USER" => .cloudIamGroupUser,
    "CLOUD_IAM_GROUP_SERVICE_ACCOUNT" => .cloudIamGroupServiceAccount,
    _ => throw ArgumentError('Unknown UserTypeSqladminV1beta4 value: $value'),
  };
}
