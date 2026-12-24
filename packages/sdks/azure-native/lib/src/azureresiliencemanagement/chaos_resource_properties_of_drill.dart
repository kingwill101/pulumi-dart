// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity.dart';

/// Chaos Resource properties.
class const ChaosResourcePropertiesOfDrill({
  /// Identity to be used by the Chaos Resource for invoking faults on resources.
  required final pulumi.Input<AssociatedIdentity>
  chaosResourceIdentityForFaults,

  /// Identity to use for Chaos Resource operations.
  required final pulumi.Input<AssociatedIdentity> identity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chaosResourceIdentityForFaults':
          pulumi.Input.mapInputValue<AssociatedIdentity, Map<String, dynamic>>(
            chaosResourceIdentityForFaults,
            (value) => value.toMap(),
          ),
      'identity':
          pulumi.Input.mapInputValue<AssociatedIdentity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chaosResourceIdentityForFaults: pulumi.decodeObjectInput(
        map['chaosResourceIdentityForFaults'],
        AssociatedIdentity.fromMap,
      ),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        AssociatedIdentity.fromMap,
      ),
    );
  }
}
