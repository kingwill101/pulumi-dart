// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity_response.dart';

/// Health Model properties.
class const HealthModelPropertiesOfDrillResponse({
  /// Full ARM Id of the Health Model.
  required final pulumi.Input<String> healthModelId,

  /// Identity to use for Health Model operations.
  required final pulumi.Input<AssociatedIdentityResponse> identity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthModelId': healthModelId,
      'identity':
          pulumi.Input.mapInputValue<
            AssociatedIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthModelId: pulumi.decodeInput(
        map['healthModelId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        AssociatedIdentityResponse.fromMap,
      ),
    );
  }
}
