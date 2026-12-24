// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScraperRoleConfiguration({
  /// ARN of the source role configuration. Must be an IAM role ARN.
  final pulumi.Input<String?>? sourceRoleArn,

  /// ARN of the target role configuration. Must be an IAM role ARN.
  final pulumi.Input<String?>? targetRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceRoleArn': ?sourceRoleArn,
      'targetRoleArn': ?targetRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceRoleArn: pulumi.decodeOptionalInput(
        map['sourceRoleArn'],
        pulumi.decodeString,
      ),
      targetRoleArn: pulumi.decodeOptionalInput(
        map['targetRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
