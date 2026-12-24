// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterIpAllocationPolicyAdditionalPodRangesConfig({
  /// Name for pod secondary ipv4 range which has the actual range defined ahead.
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
