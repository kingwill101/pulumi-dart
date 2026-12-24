// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A GroupPlacementPolicy specifies resource placement configuration. It specifies the failure bucket separation as well as network locality
class const ResourcePolicyGroupPlacementPolicyResponse({
  /// The number of availability domains to spread instances across. If two instances are in different availability domain, they are not in the same low latency network.
  required final pulumi.Input<int> availabilityDomainCount,

  /// Specifies network collocation
  required final pulumi.Input<String> collocation,

  /// Specifies network locality
  required final pulumi.Input<String> locality,

  /// Specifies the number of max logical switches.
  required final pulumi.Input<int> maxDistance,

  /// Scope specifies the availability domain to which the VMs should be spread.
  required final pulumi.Input<String> scope,

  /// Specifies the number of slices in a multislice workload.
  required final pulumi.Input<int> sliceCount,

  /// Specifies instances to hosts placement relationship
  required final pulumi.Input<String> style,

  /// Specifies the shape of the TPU slice
  required final pulumi.Input<String> tpuTopology,

  /// Number of VMs in this placement group. Google does not recommend that you use this field unless you use a compact policy and you want your policy to work only if it contains this exact number of VMs.
  required final pulumi.Input<int> vmCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityDomainCount': availabilityDomainCount,
      'collocation': collocation,
      'locality': locality,
      'maxDistance': maxDistance,
      'scope': scope,
      'sliceCount': sliceCount,
      'style': style,
      'tpuTopology': tpuTopology,
      'vmCount': vmCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityDomainCount: pulumi.decodeInput(
        map['availabilityDomainCount'],
        pulumi.decodeInt,
      ),
      collocation: pulumi.decodeInput(map['collocation'], pulumi.decodeString),
      locality: pulumi.decodeInput(map['locality'], pulumi.decodeString),
      maxDistance: pulumi.decodeInput(map['maxDistance'], pulumi.decodeInt),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      sliceCount: pulumi.decodeInput(map['sliceCount'], pulumi.decodeInt),
      style: pulumi.decodeInput(map['style'], pulumi.decodeString),
      tpuTopology: pulumi.decodeInput(map['tpuTopology'], pulumi.decodeString),
      vmCount: pulumi.decodeInput(map['vmCount'], pulumi.decodeInt),
    );
  }
}
