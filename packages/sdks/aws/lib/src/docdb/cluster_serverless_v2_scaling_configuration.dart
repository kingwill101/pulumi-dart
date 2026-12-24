// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterServerlessV2ScalingConfiguration({
  /// Maximum number of Amazon DocumentDB capacity units (DCUs) for an instance in an Amazon DocumentDB Serverless cluster. Valid values are multiples of 0.5 between 1 and 256.
  required final pulumi.Input<double> maxCapacity,

  /// Minimum number of Amazon DocumentDB capacity units (DCUs) for an instance in an Amazon DocumentDB Serverless cluster. Valid values are multiples of 0.5 between 0.5 and 256.
  required final pulumi.Input<double> minCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacity': maxCapacity,
      'minCapacity': minCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCapacity: pulumi.decodeInput(map['maxCapacity'], pulumi.decodeNumber),
      minCapacity: pulumi.decodeInput(map['minCapacity'], pulumi.decodeNumber),
    );
  }
}
