// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity.dart';

/// RecoveryPlan properties.
class const RecoveryPlanPropertiesOfDrill({
  /// Identity to use for RecoveryPlan operations.
  required final pulumi.Input<AssociatedIdentity> identity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          pulumi.Input.mapInputValue<AssociatedIdentity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeObjectInput(
        map['identity'],
        AssociatedIdentity.fromMap,
      ),
    );
  }
}
