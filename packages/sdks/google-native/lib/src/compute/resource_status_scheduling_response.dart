// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceStatusSchedulingResponse({
  /// Specifies the availability domain (AD), which this instance should be scheduled on. The AD belongs to the spread GroupPlacementPolicy resource policy that has been assigned to the instance. Specify a value between 1-max count of availability domains in your GroupPlacementPolicy. See go/placement-policy-extension for more details.
  required final pulumi.Input<int> availabilityDomain,

  /// Time in future when the instance will be terminated in RFC3339 text format.
  required final pulumi.Input<String> terminationTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityDomain': availabilityDomain,
      'terminationTimestamp': terminationTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityDomain: pulumi.decodeInput(
        map['availabilityDomain'],
        pulumi.decodeInt,
      ),
      terminationTimestamp: pulumi.decodeInput(
        map['terminationTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
