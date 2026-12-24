// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AwsClusterControlPlaneSshConfig({
  /// The name of the EC2 key pair used to login into cluster machines.
  required final pulumi.Input<String> ec2KeyPair,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ec2KeyPair': ec2KeyPair};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ec2KeyPair: pulumi.decodeInput(map['ec2KeyPair'], pulumi.decodeString),
    );
  }
}
