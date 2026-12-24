// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGroupUser({
  /// User ARN.
  required final pulumi.Input<String> arn,

  /// Path to the IAM user.
  required final pulumi.Input<String> path,

  /// Stable and unique string identifying the IAM user.
  required final pulumi.Input<String> userId,

  /// Name of the IAM user.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'path': path,
      'userId': userId,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
