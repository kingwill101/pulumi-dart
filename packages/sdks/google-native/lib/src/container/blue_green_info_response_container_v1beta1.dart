// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information relevant to blue-green upgrade.
class const BlueGreenInfoResponseContainerV1beta1({
  /// The resource URLs of the [managed instance groups] (/compute/docs/instance-groups/creating-groups-of-managed-instances) associated with blue pool.
  required final pulumi.Input<List<String>> blueInstanceGroupUrls,

  /// Time to start deleting blue pool to complete blue-green upgrade, in [RFC3339](https://www.ietf.org/rfc/rfc3339.txt) text format.
  required final pulumi.Input<String> bluePoolDeletionStartTime,

  /// The resource URLs of the [managed instance groups] (/compute/docs/instance-groups/creating-groups-of-managed-instances) associated with green pool.
  required final pulumi.Input<List<String>> greenInstanceGroupUrls,

  /// Version of green pool.
  required final pulumi.Input<String> greenPoolVersion,

  /// Current blue-green upgrade phase.
  required final pulumi.Input<String> phase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueInstanceGroupUrls': blueInstanceGroupUrls,
      'bluePoolDeletionStartTime': bluePoolDeletionStartTime,
      'greenInstanceGroupUrls': greenInstanceGroupUrls,
      'greenPoolVersion': greenPoolVersion,
      'phase': phase,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueInstanceGroupUrls: pulumi.decodeInput(
        map['blueInstanceGroupUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bluePoolDeletionStartTime: pulumi.decodeInput(
        map['bluePoolDeletionStartTime'],
        pulumi.decodeString,
      ),
      greenInstanceGroupUrls: pulumi.decodeInput(
        map['greenInstanceGroupUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      greenPoolVersion: pulumi.decodeInput(
        map['greenPoolVersion'],
        pulumi.decodeString,
      ),
      phase: pulumi.decodeInput(map['phase'], pulumi.decodeString),
    );
  }
}
