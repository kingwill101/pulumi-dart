// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectEnvironmentRegistryCredential({
  /// ARN or name of credentials created using AWS Secrets Manager.
  required final pulumi.Input<String> credential,

  /// Service that created the credentials to access a private Docker registry. Valid
  /// value: `SECRETS_MANAGER` (AWS Secrets Manager).
  required final pulumi.Input<String> credentialProvider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credential': credential,
      'credentialProvider': credentialProvider,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credential: pulumi.decodeInput(map['credential'], pulumi.decodeString),
      credentialProvider: pulumi.decodeInput(
        map['credentialProvider'],
        pulumi.decodeString,
      ),
    );
  }
}
