// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionInstanceGroupManagerResourcePolicy({
  /// The URL of the workload policy that is specified for this managed instance group. It can be a full or partial URL.
  required final pulumi.Input<String> workloadPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'workloadPolicy': workloadPolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workloadPolicy: pulumi.decodeInput(
        map['workloadPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
