// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_group_placement_policy_collocation.dart';
import 'resource_policy_group_placement_policy_locality.dart';
import 'resource_policy_group_placement_policy_scope.dart';
import 'resource_policy_group_placement_policy_style.dart';

/// A GroupPlacementPolicy specifies resource placement configuration. It specifies the failure bucket separation as well as network locality
class const ResourcePolicyGroupPlacementPolicy({
  /// The number of availability domains to spread instances across. If two instances are in different availability domain, they are not in the same low latency network.
  final pulumi.Input<int?>? availabilityDomainCount,

  /// Specifies network collocation
  final pulumi.Input<ResourcePolicyGroupPlacementPolicyCollocation?>?
  collocation,

  /// Specifies network locality
  final pulumi.Input<ResourcePolicyGroupPlacementPolicyLocality?>? locality,

  /// Specifies the number of max logical switches.
  final pulumi.Input<int?>? maxDistance,

  /// Scope specifies the availability domain to which the VMs should be spread.
  final pulumi.Input<ResourcePolicyGroupPlacementPolicyScope?>? scope,

  /// Specifies the number of slices in a multislice workload.
  final pulumi.Input<int?>? sliceCount,

  /// Specifies instances to hosts placement relationship
  final pulumi.Input<ResourcePolicyGroupPlacementPolicyStyle?>? style,

  /// Specifies the shape of the TPU slice
  final pulumi.Input<String?>? tpuTopology,

  /// Number of VMs in this placement group. Google does not recommend that you use this field unless you use a compact policy and you want your policy to work only if it contains this exact number of VMs.
  final pulumi.Input<int?>? vmCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityDomainCount': ?availabilityDomainCount,
      'collocation':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyGroupPlacementPolicyCollocation,
            String
          >(collocation, (value) => value.wireValue),
      'locality':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyGroupPlacementPolicyLocality,
            String
          >(locality, (value) => value.wireValue),
      'maxDistance': ?maxDistance,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyGroupPlacementPolicyScope,
            String
          >(scope, (value) => value.wireValue),
      'sliceCount': ?sliceCount,
      'style':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyGroupPlacementPolicyStyle,
            String
          >(style, (value) => value.wireValue),
      'tpuTopology': ?tpuTopology,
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
        ResourcePolicyGroupPlacementPolicyCollocation.fromValue,
      ),
      locality: pulumi.decodeEnumOptionalInput(
        map['locality'],
        ResourcePolicyGroupPlacementPolicyLocality.fromValue,
      ),
      maxDistance: pulumi.decodeOptionalInput(
        map['maxDistance'],
        pulumi.decodeInt,
      ),
      scope: pulumi.decodeEnumOptionalInput(
        map['scope'],
        ResourcePolicyGroupPlacementPolicyScope.fromValue,
      ),
      sliceCount: pulumi.decodeOptionalInput(
        map['sliceCount'],
        pulumi.decodeInt,
      ),
      style: pulumi.decodeEnumOptionalInput(
        map['style'],
        ResourcePolicyGroupPlacementPolicyStyle.fromValue,
      ),
      tpuTopology: pulumi.decodeOptionalInput(
        map['tpuTopology'],
        pulumi.decodeString,
      ),
      vmCount: pulumi.decodeOptionalInput(map['vmCount'], pulumi.decodeInt),
    );
  }
}
