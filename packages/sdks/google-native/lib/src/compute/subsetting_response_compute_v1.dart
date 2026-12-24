// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subsetting configuration for this BackendService. Currently this is applicable only for Internal TCP/UDP load balancing, Internal HTTP(S) load balancing and Traffic Director.
class const SubsettingResponseComputeV1({
  required final pulumi.Input<String> policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policy': policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(policy: pulumi.decodeInput(map['policy'], pulumi.decodeString));
  }
}
