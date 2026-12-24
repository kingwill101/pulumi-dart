// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableGlobalSecondaryIndexOnDemandThroughput({
  required final pulumi.Input<int> maxReadRequestUnits,
  required final pulumi.Input<int> maxWriteRequestUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReadRequestUnits': maxReadRequestUnits,
      'maxWriteRequestUnits': maxWriteRequestUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReadRequestUnits: pulumi.decodeInput(
        map['maxReadRequestUnits'],
        pulumi.decodeInt,
      ),
      maxWriteRequestUnits: pulumi.decodeInput(
        map['maxWriteRequestUnits'],
        pulumi.decodeInt,
      ),
    );
  }
}
