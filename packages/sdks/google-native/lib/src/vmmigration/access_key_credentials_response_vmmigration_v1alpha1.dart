// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message describing AWS Credentials using access key id and secret.
class const AccessKeyCredentialsResponseVmmigrationV1alpha1({
  /// AWS access key ID.
  required final pulumi.Input<String> accessKeyId,

  /// Input only. AWS secret access key.
  required final pulumi.Input<String> secretAccessKey,

  /// Input only. AWS session token. Used only when AWS security token service (STS) is responsible for creating the temporary credentials.
  required final pulumi.Input<String> sessionToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': accessKeyId,
      'secretAccessKey': secretAccessKey,
      'sessionToken': sessionToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeInput(map['accessKeyId'], pulumi.decodeString),
      secretAccessKey: pulumi.decodeInput(
        map['secretAccessKey'],
        pulumi.decodeString,
      ),
      sessionToken: pulumi.decodeInput(
        map['sessionToken'],
        pulumi.decodeString,
      ),
    );
  }
}
