// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapacityTaskInstancesToExclude({
  /// Set of EC2 instance IDs (of user-owned instances running on the Outpost) that the capacity task must not stop. At least one instance ID is required.
  required final pulumi.Input<List<String>> instances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instances': instances};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instances: pulumi.decodeInput(
        map['instances'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
