// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResourcePolicyGroupPlacementPolicy({
  /// The number of availability domains instances will be spread across. If two instances are in different
  /// availability domain, they will not be put in the same low latency network
  required final pulumi.Input<int> availabilityDomainCount,

  /// Collocation specifies whether to place VMs inside the same availability domain on the same low-latency network.
  /// Specify 'COLLOCATED' to enable collocation. Can only be specified with 'vm_count'. If compute instances are created
  /// with a COLLOCATED policy, then exactly 'vm_count' instances must be created at the same time with the resource policy
  /// attached. Possible values: ["COLLOCATED"]
  required final pulumi.Input<String> collocation,

  /// Specifies the shape of the GPU slice, in slice based GPU families eg. A4X.
  required final pulumi.Input<String> gpuTopology,

  /// Specifies the number of max logical switches.
  required final pulumi.Input<int> maxDistance,

  /// Specifies the shape of the TPU slice.
  required final pulumi.Input<String> tpuTopology,

  /// Number of VMs in this placement group. Google does not recommend that you use this field
  /// unless you use a compact policy and you want your policy to work only if it contains this
  /// exact number of VMs.
  required final pulumi.Input<int> vmCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityDomainCount': availabilityDomainCount,
      'collocation': collocation,
      'gpuTopology': gpuTopology,
      'maxDistance': maxDistance,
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
      gpuTopology: pulumi.decodeInput(map['gpuTopology'], pulumi.decodeString),
      maxDistance: pulumi.decodeInput(map['maxDistance'], pulumi.decodeInt),
      tpuTopology: pulumi.decodeInput(map['tpuTopology'], pulumi.decodeString),
      vmCount: pulumi.decodeInput(map['vmCount'], pulumi.decodeInt),
    );
  }
}
