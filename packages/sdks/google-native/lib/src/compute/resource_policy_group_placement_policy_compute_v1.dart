// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_group_placement_policy_collocation_compute_v1.dart';

/// A GroupPlacementPolicy specifies resource placement configuration. It specifies the failure bucket separation as well as network locality
class const ResourcePolicyGroupPlacementPolicyComputeV1({
  /// The number of availability domains to spread instances across. If two instances are in different availability domain, they are not in the same low latency network.
  final pulumi.Input<int?>? availabilityDomainCount,

  /// Specifies network collocation
  final pulumi.Input<ResourcePolicyGroupPlacementPolicyCollocationComputeV1?>?
  collocation,

  /// Number of VMs in this placement group. Google does not recommend that you use this field unless you use a compact policy and you want your policy to work only if it contains this exact number of VMs.
  final pulumi.Input<int?>? vmCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityDomainCount': ?availabilityDomainCount,
      'collocation':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyGroupPlacementPolicyCollocationComputeV1,
            String
          >(collocation, (value) => value.wireValue),
      'vmCount': ?vmCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityDomainCount: pulumi.decodeOptionalInput(
        map['availabilityDomainCount'],
        pulumi.decodeInt,
      ),
      collocation: pulumi.decodeEnumOptionalInput(
        map['collocation'],
        ResourcePolicyGroupPlacementPolicyCollocationComputeV1.fromValue,
      ),
      vmCount: pulumi.decodeOptionalInput(map['vmCount'], pulumi.decodeInt),
    );
  }
}
