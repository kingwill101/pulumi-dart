import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionHttpConfigBearerTokenAuthentication({
  /// The token SecretManager secret version to authenticate as.
  final pulumi.Input<String?>? tokenSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tokenSecretVersion': ?tokenSecretVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tokenSecretVersion: pulumi.decodeOptionalInput(
        map['tokenSecretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
