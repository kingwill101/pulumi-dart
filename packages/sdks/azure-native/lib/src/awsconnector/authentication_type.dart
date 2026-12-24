import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum AuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aMAZONCOGNITOUSERPOOLS("AMAZON_COGNITO_USER_POOLS"),
  aPIKEY("API_KEY"),
  aWSIAM("AWS_IAM"),
  aWSLAMBDA("AWS_LAMBDA"),
  oPENIDCONNECT("OPENID_CONNECT");

  static AuthenticationType fromValue(String value) => switch (value) {
    "AMAZON_COGNITO_USER_POOLS" => .aMAZONCOGNITOUSERPOOLS,
    "API_KEY" => .aPIKEY,
    "AWS_IAM" => .aWSIAM,
    "AWS_LAMBDA" => .aWSLAMBDA,
    "OPENID_CONNECT" => .oPENIDCONNECT,
    _ => throw ArgumentError('Unknown AuthenticationType value: $value'),
  };
}
