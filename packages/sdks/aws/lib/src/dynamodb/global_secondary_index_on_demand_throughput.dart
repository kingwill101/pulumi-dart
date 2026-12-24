// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlobalSecondaryIndexOnDemandThroughput({
  /// Maximum number of read request units for this index.
  final pulumi.Input<int?>? maxReadRequestUnits,

  /// Maximum number of write request units for this index.
  final pulumi.Input<int?>? maxWriteRequestUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReadRequestUnits': ?maxReadRequestUnits,
      'maxWriteRequestUnits': ?maxWriteRequestUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReadRequestUnits: pulumi.decodeOptionalInput(
        map['maxReadRequestUnits'],
        pulumi.decodeInt,
      ),
      maxWriteRequestUnits: pulumi.decodeOptionalInput(
        map['maxWriteRequestUnits'],
        pulumi.decodeInt,
      ),
    );
  }
}
