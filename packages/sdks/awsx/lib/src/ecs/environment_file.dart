// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentFile({
  /// The ARN of the bucket that contains the environment file.
  required final pulumi.Input<String> bucketArn,

  /// The object key of the environment file.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketArn': bucketArn, 'key': key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
