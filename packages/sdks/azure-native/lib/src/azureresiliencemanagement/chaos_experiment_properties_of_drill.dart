// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity.dart';

/// Chaos Experiment properties.
class const ChaosExperimentPropertiesOfDrill({
  /// Identity to be used by the Chaos Experiment for invoking faults on resources.
  final pulumi.Input<AssociatedIdentity?>? chaosExperimentIdentityForFaults,

  /// Identity to use for Chaos Experiment operations.
  final pulumi.Input<AssociatedIdentity?>? identity,

  /// Region for chaosExperiment resource.
  final pulumi.Input<String?>? region,

  /// Subscription for chaosExperiment resource.
  final pulumi.Input<String?>? subscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chaosExperimentIdentityForFaults':
          ?pulumi.Input.mapOptionalInputValue<
            AssociatedIdentity,
            Map<String, dynamic>
          >(chaosExperimentIdentityForFaults, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AssociatedIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'region': ?region,
      'subscription': ?subscription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chaosExperimentIdentityForFaults: pulumi.decodeOptionalObjectInput(
        map['chaosExperimentIdentityForFaults'],
        AssociatedIdentity.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AssociatedIdentity.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subscription: pulumi.decodeOptionalInput(
        map['subscription'],
        pulumi.decodeString,
      ),
    );
  }
}
