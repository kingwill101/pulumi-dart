// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetStandbyPoolElasticityProfile({
  /// Specifies the maximum number of virtual machines in the standby pool.
  required final pulumi.Input<int> maxReadyCapacity,

  /// Specifies the desired minimum number of virtual machines in the standby pool.
  ///
  /// &gt; **Note:** `minReadyCapacity` cannot exceed `maxReadyCapacity`.
  required final pulumi.Input<int> minReadyCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReadyCapacity': maxReadyCapacity,
      'minReadyCapacity': minReadyCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReadyCapacity: pulumi.decodeInput(
        map['maxReadyCapacity'],
        pulumi.decodeInt,
      ),
      minReadyCapacity: pulumi.decodeInput(
        map['minReadyCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
