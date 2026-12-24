// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of DBClusterRole
class const DBClusterRoleResponse({
  /// The name of the feature associated with the AWS Identity and Access Management (IAM) role. For the list of supported feature names, see DBEngineVersion in the Amazon RDS API Reference.
  final pulumi.Input<String?>? featureName,

  /// The Amazon Resource Name (ARN) of the IAM role that is associated with the DB cluster.
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'featureName': ?featureName, 'roleArn': ?roleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureName: pulumi.decodeOptionalInput(
        map['featureName'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
