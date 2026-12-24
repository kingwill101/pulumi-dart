// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableBucketReplicationRuleDestination({
  /// ARN of destination table bucket to replicate source tables to.
  required final pulumi.Input<String> destinationTableBucketArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationTableBucketArn': destinationTableBucketArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationTableBucketArn: pulumi.decodeInput(
        map['destinationTableBucketArn'],
        pulumi.decodeString,
      ),
    );
  }
}
