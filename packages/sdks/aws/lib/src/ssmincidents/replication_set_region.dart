// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicationSetRegion({
  /// ARN of the customer managed key. If omitted, AWS manages the AWS KMS keys for you, using an AWS owned key, as indicated by a default value of `DefaultKey`.
  final pulumi.Input<String?>? kmsKeyArn,

  /// The name of the Region, such as `ap-southeast-2`.
  required final pulumi.Input<String> name,

  /// The current status of the Region.
  /// * Valid Values: `ACTIVE` | `CREATING` | `UPDATING` | `DELETING` | `FAILED`
  final pulumi.Input<String?>? status,

  /// More information about the status of a Region.
  final pulumi.Input<String?>? statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyArn': ?kmsKeyArn,
      'name': name,
      'status': ?status,
      'statusMessage': ?statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
