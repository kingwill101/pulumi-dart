// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The cloudwatch to kinesis connection configuration
class const DefenderForContainersAwsOfferingCloudWatchToKinesisResponse({
  /// The cloud role ARN in AWS used by CloudWatch to transfer data into Kinesis
  final pulumi.Input<String?>? cloudRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cloudRoleArn': ?cloudRoleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRoleArn: pulumi.decodeOptionalInput(
        map['cloudRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
