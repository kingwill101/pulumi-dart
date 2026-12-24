// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ProvisionedThroughput
class const ProvisionedThroughputResponse({
  /// The maximum number of strongly consistent reads consumed per second before DynamoDB returns a ``ThrottlingException``. For more information, see [Specifying Read and Write Requirements](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/ProvisionedThroughput.html) in the *Amazon DynamoDB Developer Guide*. If read/write capacity mode is ``PAY_PER_REQUEST`` the value is set to 0.
  final pulumi.Input<int?>? readCapacityUnits,

  /// The maximum number of writes consumed per second before DynamoDB returns a ``ThrottlingException``. For more information, see [Specifying Read and Write Requirements](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/ProvisionedThroughput.html) in the *Amazon DynamoDB Developer Guide*. If read/write capacity mode is ``PAY_PER_REQUEST`` the value is set to 0.
  final pulumi.Input<int?>? writeCapacityUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readCapacityUnits': ?readCapacityUnits,
      'writeCapacityUnits': ?writeCapacityUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readCapacityUnits: pulumi.decodeOptionalInput(
        map['readCapacityUnits'],
        pulumi.decodeInt,
      ),
      writeCapacityUnits: pulumi.decodeOptionalInput(
        map['writeCapacityUnits'],
        pulumi.decodeInt,
      ),
    );
  }
}
