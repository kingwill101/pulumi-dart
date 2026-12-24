// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheOriginAwsV4Authentication({
  /// The access key ID your origin uses to identify the key.
  required final pulumi.Input<String> accessKeyId,

  /// The name of the AWS region that your origin is in.
  required final pulumi.Input<String> originRegion,

  /// The Secret Manager secret version of the secret access key used by your origin.
  ///
  /// This is the resource name of the secret version in the format 'projects/*/secrets/*/versions/*' where the '*' values are replaced by the project, secret, and version you require.
  required final pulumi.Input<String> secretAccessKeyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': accessKeyId,
      'originRegion': originRegion,
      'secretAccessKeyVersion': secretAccessKeyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeInput(map['accessKeyId'], pulumi.decodeString),
      originRegion: pulumi.decodeInput(
        map['originRegion'],
        pulumi.decodeString,
      ),
      secretAccessKeyVersion: pulumi.decodeInput(
        map['secretAccessKeyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
