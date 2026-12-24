// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subsetting_policy_compute_v1.dart';

/// Subsetting configuration for this BackendService. Currently this is applicable only for Internal TCP/UDP load balancing, Internal HTTP(S) load balancing and Traffic Director.
class const SubsettingComputeV1({
  final pulumi.Input<SubsettingPolicyComputeV1?>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            SubsettingPolicyComputeV1,
            String
          >(policy, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeEnumOptionalInput(
        map['policy'],
        SubsettingPolicyComputeV1.fromValue,
      ),
    );
  }
}
