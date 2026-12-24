// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicationInstanceKerberosAuthenticationSettings({
  /// ARN of the IAM role that grants AWS DMS access to the secret containing key cache file for the Kerberos authentication.
  required final pulumi.Input<String> keyCacheSecretIamArn,

  /// Secret ID that stores the key cache file required for Kerberos authentication.
  required final pulumi.Input<String> keyCacheSecretId,

  /// Contents of krb5 configuration file required for Kerberos authentication.
  required final pulumi.Input<String> krb5FileContents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyCacheSecretIamArn': keyCacheSecretIamArn,
      'keyCacheSecretId': keyCacheSecretId,
      'krb5FileContents': krb5FileContents,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyCacheSecretIamArn: pulumi.decodeInput(
        map['keyCacheSecretIamArn'],
        pulumi.decodeString,
      ),
      keyCacheSecretId: pulumi.decodeInput(
        map['keyCacheSecretId'],
        pulumi.decodeString,
      ),
      krb5FileContents: pulumi.decodeInput(
        map['krb5FileContents'],
        pulumi.decodeString,
      ),
    );
  }
}
