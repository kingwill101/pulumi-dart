// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL VM Troubleshoot UnhealthyReplica scenario information.
class const UnhealthyReplicaInfoResponse({
  /// The name of the availability group
  final pulumi.Input<String?>? availabilityGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'availabilityGroupName': ?availabilityGroupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityGroupName: pulumi.decodeOptionalInput(
        map['availabilityGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
