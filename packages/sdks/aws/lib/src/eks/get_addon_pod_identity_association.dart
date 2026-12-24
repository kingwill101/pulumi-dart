// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAddonPodIdentityAssociation({
  /// ARN of the IAM role associated with the EKS add-on.
  required final pulumi.Input<String> roleArn,

  /// Service account associated with the EKS add-on.
  required final pulumi.Input<String> serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roleArn': roleArn,
      'serviceAccount': serviceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
