// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LeaseSpec is a specification of a Lease.
class const LeaseSpecPatchCoordinationK8sIoV1beta1({
  /// acquireTime is a time when the current lease was acquired.
  final pulumi.Input<String?>? acquireTime,

  /// holderIdentity contains the identity of the holder of a current lease.
  final pulumi.Input<String?>? holderIdentity,

  /// leaseDurationSeconds is a duration that candidates for a lease need to wait to force acquire it. This is measure against time of last observed RenewTime.
  final pulumi.Input<int?>? leaseDurationSeconds,

  /// leaseTransitions is the number of transitions of a lease between holders.
  final pulumi.Input<int?>? leaseTransitions,

  /// renewTime is a time when the current holder of a lease has last updated the lease.
  final pulumi.Input<String?>? renewTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acquireTime': ?acquireTime,
      'holderIdentity': ?holderIdentity,
      'leaseDurationSeconds': ?leaseDurationSeconds,
      'leaseTransitions': ?leaseTransitions,
      'renewTime': ?renewTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acquireTime: pulumi.decodeOptionalInput(
        map['acquireTime'],
        pulumi.decodeString,
      ),
      holderIdentity: pulumi.decodeOptionalInput(
        map['holderIdentity'],
        pulumi.decodeString,
      ),
      leaseDurationSeconds: pulumi.decodeOptionalInput(
        map['leaseDurationSeconds'],
        pulumi.decodeInt,
      ),
      leaseTransitions: pulumi.decodeOptionalInput(
        map['leaseTransitions'],
        pulumi.decodeInt,
      ),
      renewTime: pulumi.decodeOptionalInput(
        map['renewTime'],
        pulumi.decodeString,
      ),
    );
  }
}
