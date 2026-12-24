// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LeaseSpec is a specification of a Lease.
class const LeaseSpecPatch({
  /// acquireTime is a time when the current lease was acquired.
  final pulumi.Input<String?>? acquireTime,

  /// holderIdentity contains the identity of the holder of a current lease. If Coordinated Leader Election is used, the holder identity must be equal to the elected LeaseCandidate.metadata.name field.
  final pulumi.Input<String?>? holderIdentity,

  /// leaseDurationSeconds is a duration that candidates for a lease need to wait to force acquire it. This is measured against the time of last observed renewTime.
  final pulumi.Input<int?>? leaseDurationSeconds,

  /// leaseTransitions is the number of transitions of a lease between holders.
  final pulumi.Input<int?>? leaseTransitions,

  /// preferredHolder signals to a lease holder that the lease has a more optimal holder and should be given up. This field can only be set if Strategy is also set.
  final pulumi.Input<String?>? preferredHolder,

  /// renewTime is a time when the current holder of a lease has last updated the lease.
  final pulumi.Input<String?>? renewTime,

  /// strategy indicates the strategy for picking the leader for coordinated leader election. If the field is not specified, there is no active coordination for this lease. (Alpha) Using this field requires the CoordinatedLeaderElection feature gate to be enabled.
  final pulumi.Input<String?>? strategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acquireTime': ?acquireTime,
      'holderIdentity': ?holderIdentity,
      'leaseDurationSeconds': ?leaseDurationSeconds,
      'leaseTransitions': ?leaseTransitions,
      'preferredHolder': ?preferredHolder,
      'renewTime': ?renewTime,
      'strategy': ?strategy,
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
      preferredHolder: pulumi.decodeOptionalInput(
        map['preferredHolder'],
        pulumi.decodeString,
      ),
      renewTime: pulumi.decodeOptionalInput(
        map['renewTime'],
        pulumi.decodeString,
      ),
      strategy: pulumi.decodeOptionalInput(
        map['strategy'],
        pulumi.decodeString,
      ),
    );
  }
}
