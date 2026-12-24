// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';

/// Recovery plan A2A specific details.
class const RecoveryPlanA2ADetailsResponse({
  /// Gets the Instance type.
  /// Expected value is 'A2A'.
  required final pulumi.Input<String> instanceType,

  /// The primary extended location.
  final pulumi.Input<ExtendedLocationResponse?>? primaryExtendedLocation,

  /// The primary zone.
  final pulumi.Input<String?>? primaryZone,

  /// The recovery extended location.
  final pulumi.Input<ExtendedLocationResponse?>? recoveryExtendedLocation,

  /// The recovery zone.
  final pulumi.Input<String?>? recoveryZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': instanceType,
      'primaryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(primaryExtendedLocation, (value) => value.toMap()),
      'primaryZone': ?primaryZone,
      'recoveryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(recoveryExtendedLocation, (value) => value.toMap()),
      'recoveryZone': ?recoveryZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      primaryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['primaryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      primaryZone: pulumi.decodeOptionalInput(
        map['primaryZone'],
        pulumi.decodeString,
      ),
      recoveryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['recoveryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      recoveryZone: pulumi.decodeOptionalInput(
        map['recoveryZone'],
        pulumi.decodeString,
      ),
    );
  }
}
