// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionAwsAccessRole({
  /// The user’s AWS IAM Role that trusts the Google-owned AWS IAM user Connection.
  required final pulumi.Input<String> iamRoleId,

  /// (Output)
  /// A unique Google-owned and Google-generated identity for the Connection. This identity will be used to access the user's AWS IAM Role.
  final pulumi.Input<String?>? identity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'iamRoleId': iamRoleId, 'identity': ?identity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamRoleId: pulumi.decodeInput(map['iamRoleId'], pulumi.decodeString),
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
    );
  }
}
