// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomKeyStoreXksProxyAuthenticationCredential({
  /// Unique identifier for the raw secret access key.
  required final pulumi.Input<String> accessKeyId,

  /// Secret string of 43-64 characters.
  required final pulumi.Input<String> rawSecretAccessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': accessKeyId,
      'rawSecretAccessKey': rawSecretAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeInput(map['accessKeyId'], pulumi.decodeString),
      rawSecretAccessKey: pulumi.decodeInput(
        map['rawSecretAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
