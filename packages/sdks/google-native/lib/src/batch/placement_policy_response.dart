// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PlacementPolicy describes a group placement policy for the VMs controlled by this AllocationPolicy.
class const PlacementPolicyResponse({
  /// UNSPECIFIED vs. COLLOCATED (default UNSPECIFIED). Use COLLOCATED when you want VMs to be located close to each other for low network latency between the VMs. No placement policy will be generated when collocation is UNSPECIFIED.
  required final pulumi.Input<String> collocation,

  /// When specified, causes the job to fail if more than max_distance logical switches are required between VMs. Batch uses the most compact possible placement of VMs even when max_distance is not specified. An explicit max_distance makes that level of compactness a strict requirement. Not yet implemented
  required final pulumi.Input<String> maxDistance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collocation': collocation,
      'maxDistance': maxDistance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collocation: pulumi.decodeInput(map['collocation'], pulumi.decodeString),
      maxDistance: pulumi.decodeInput(map['maxDistance'], pulumi.decodeString),
    );
  }
}
