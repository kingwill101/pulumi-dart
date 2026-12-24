// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataLakeConfigurationLifecycleConfigurationTransition({
  /// Number of days before data transition to a different S3 Storage Class in the Amazon Security Lake object.
  final pulumi.Input<int?>? days,

  /// The range of storage classes that you can choose from based on the data access, resiliency, and cost requirements of your workloads.
  final pulumi.Input<String?>? storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': ?days, 'storageClass': ?storageClass};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
