// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterIpAllocationPolicyAdditionalPodRangesConfig({
  /// The names of the Pod ranges to add to the cluster.
  required final pulumi.Input<List<String>> podRangeNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'podRangeNames': podRangeNames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podRangeNames: pulumi.decodeInput(
        map['podRangeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
