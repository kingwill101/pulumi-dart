// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity_response.dart';

/// Chaos Experiment properties.
class const ChaosExperimentPropertiesOfDrillResponse({
  /// Chaos Experiment resource created for this Drill
  required final pulumi.Input<String> chaosExperimentId,

  /// Identity to be used by the Chaos Experiment for invoking faults on resources.
  final pulumi.Input<AssociatedIdentityResponse?>?
  chaosExperimentIdentityForFaults,

  /// Duration of faults.
  required final pulumi.Input<int> faultDurationInMin,

  /// Identity to use for Chaos Experiment operations.
  final pulumi.Input<AssociatedIdentityResponse?>? identity,

  /// Region for chaosExperiment resource.
  final pulumi.Input<String?>? region,

  /// Subscription for chaosExperiment resource.
  final pulumi.Input<String?>? subscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chaosExperimentId': chaosExperimentId,
      'chaosExperimentIdentityForFaults':
          ?pulumi.Input.mapOptionalInputValue<
            AssociatedIdentityResponse,
            Map<String, dynamic>
          >(chaosExperimentIdentityForFaults, (value) => value.toMap()),
      'faultDurationInMin': faultDurationInMin,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AssociatedIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'region': ?region,
      'subscription': ?subscription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chaosExperimentId: pulumi.decodeInput(
        map['chaosExperimentId'],
        pulumi.decodeString,
      ),
      chaosExperimentIdentityForFaults: pulumi.decodeOptionalObjectInput(
        map['chaosExperimentIdentityForFaults'],
        AssociatedIdentityResponse.fromMap,
      ),
      faultDurationInMin: pulumi.decodeInput(
        map['faultDurationInMin'],
        pulumi.decodeInt,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AssociatedIdentityResponse.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subscription: pulumi.decodeOptionalInput(
        map['subscription'],
        pulumi.decodeString,
      ),
    );
  }
}
