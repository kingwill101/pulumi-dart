// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A GroupPlacementPolicy specifies resource placement configuration. It specifies the failure bucket separation as well as network locality
class const ResourcePolicyGroupPlacementPolicyResponseComputeV1({
  /// The number of availability domains to spread instances across. If two instances are in different availability domain, they are not in the same low latency network.
  required final pulumi.Input<int> availabilityDomainCount,

  /// Specifies network collocation
  required final pulumi.Input<String> collocation,

  /// Number of VMs in this placement group. Google does not recommend that you use this field unless you use a compact policy and you want your policy to work only if it contains this exact number of VMs.
  required final pulumi.Input<int> vmCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityDomainCount': availabilityDomainCount,
      'collocation': collocation,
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
      vmCount: pulumi.decodeInput(map['vmCount'], pulumi.decodeInt),
    );
  }
}
