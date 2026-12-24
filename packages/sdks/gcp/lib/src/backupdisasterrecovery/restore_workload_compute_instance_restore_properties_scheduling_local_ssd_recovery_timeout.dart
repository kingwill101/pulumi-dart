// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadComputeInstanceRestorePropertiesSchedulingLocalSsdRecoveryTimeout({
  /// (Optional)
  final pulumi.Input<int?>? nanos,

  /// (Optional)
  final pulumi.Input<int?>? seconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nanos': ?nanos, 'seconds': ?seconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nanos: pulumi.decodeOptionalInput(map['nanos'], pulumi.decodeInt),
      seconds: pulumi.decodeOptionalInput(map['seconds'], pulumi.decodeInt),
    );
  }
}
