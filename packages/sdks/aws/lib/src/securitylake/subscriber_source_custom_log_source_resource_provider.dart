// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriberSourceCustomLogSourceResourceProvider({
  /// The location of the partition in the Amazon S3 bucket for Security Lake.
  required final pulumi.Input<String> location,

  /// The ARN of the IAM role to be used by the entity putting logs into your custom source partition.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location, 'roleArn': roleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
