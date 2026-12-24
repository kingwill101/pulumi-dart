// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity_response.dart';

/// Chaos Resource properties.
class const ChaosResourcePropertiesOfDrillResponse({
  /// Chaos Resource created for this Drill
  required final pulumi.Input<String> chaosResourceId,

  /// Identity to be used by the Chaos Resource for invoking faults on resources.
  required final pulumi.Input<AssociatedIdentityResponse>
  chaosResourceIdentityForFaults,

  /// Duration of faults.
  required final pulumi.Input<int> faultDurationInMin,

  /// Identity to use for Chaos Resource operations.
  required final pulumi.Input<AssociatedIdentityResponse> identity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chaosResourceId': chaosResourceId,
      'chaosResourceIdentityForFaults':
          pulumi.Input.mapInputValue<
            AssociatedIdentityResponse,
            Map<String, dynamic>
          >(chaosResourceIdentityForFaults, (value) => value.toMap()),
      'faultDurationInMin': faultDurationInMin,
      'identity':
          pulumi.Input.mapInputValue<
            AssociatedIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chaosResourceId: pulumi.decodeInput(
        map['chaosResourceId'],
        pulumi.decodeString,
      ),
      chaosResourceIdentityForFaults: pulumi.decodeObjectInput(
        map['chaosResourceIdentityForFaults'],
        AssociatedIdentityResponse.fromMap,
      ),
      faultDurationInMin: pulumi.decodeInput(
        map['faultDurationInMin'],
        pulumi.decodeInt,
      ),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        AssociatedIdentityResponse.fromMap,
      ),
    );
  }
}
