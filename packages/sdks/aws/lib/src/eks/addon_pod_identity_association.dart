// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AddonPodIdentityAssociation({
  /// ARN of the IAM role to associate with the service account. The EKS Pod Identity agent manages credentials to assume this role for applications in the containers in the pods that use this service account.
  required final pulumi.Input<String> roleArn,

  /// The name of the Kubernetes service account inside the cluster to associate the IAM credentials with.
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
