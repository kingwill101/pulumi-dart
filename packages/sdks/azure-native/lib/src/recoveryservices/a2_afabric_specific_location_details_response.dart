// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';

/// ExtendedLocation details data.
class const A2AFabricSpecificLocationDetailsResponse({
  /// The initial primary ExtendedLocation.
  final pulumi.Input<ExtendedLocationResponse?>? initialPrimaryExtendedLocation,

  /// Initial primary fabric location info.
  final pulumi.Input<String?>? initialPrimaryFabricLocation,

  /// The initial source zone info.
  final pulumi.Input<String?>? initialPrimaryZone,

  /// The initial recovery ExtendedLocation.
  final pulumi.Input<ExtendedLocationResponse?>?
  initialRecoveryExtendedLocation,

  /// The initial recovery fabric location info.
  final pulumi.Input<String?>? initialRecoveryFabricLocation,

  /// The initial target zone info.
  final pulumi.Input<String?>? initialRecoveryZone,

  /// The primary ExtendedLocation.
  final pulumi.Input<ExtendedLocationResponse?>? primaryExtendedLocation,

  /// Primary fabric location info.
  final pulumi.Input<String?>? primaryFabricLocation,

  /// Source zone info.
  final pulumi.Input<String?>? primaryZone,

  /// The recovery ExtendedLocation.
  final pulumi.Input<ExtendedLocationResponse?>? recoveryExtendedLocation,

  /// The recovery fabric location info.
  final pulumi.Input<String?>? recoveryFabricLocation,

  /// The target zone info.
  final pulumi.Input<String?>? recoveryZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialPrimaryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(initialPrimaryExtendedLocation, (value) => value.toMap()),
      'initialPrimaryFabricLocation': ?initialPrimaryFabricLocation,
      'initialPrimaryZone': ?initialPrimaryZone,
      'initialRecoveryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(initialRecoveryExtendedLocation, (value) => value.toMap()),
      'initialRecoveryFabricLocation': ?initialRecoveryFabricLocation,
      'initialRecoveryZone': ?initialRecoveryZone,
      'primaryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(primaryExtendedLocation, (value) => value.toMap()),
      'primaryFabricLocation': ?primaryFabricLocation,
      'primaryZone': ?primaryZone,
      'recoveryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(recoveryExtendedLocation, (value) => value.toMap()),
      'recoveryFabricLocation': ?recoveryFabricLocation,
      'recoveryZone': ?recoveryZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialPrimaryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['initialPrimaryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      initialPrimaryFabricLocation: pulumi.decodeOptionalInput(
        map['initialPrimaryFabricLocation'],
        pulumi.decodeString,
      ),
      initialPrimaryZone: pulumi.decodeOptionalInput(
        map['initialPrimaryZone'],
        pulumi.decodeString,
      ),
      initialRecoveryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['initialRecoveryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      initialRecoveryFabricLocation: pulumi.decodeOptionalInput(
        map['initialRecoveryFabricLocation'],
        pulumi.decodeString,
      ),
      initialRecoveryZone: pulumi.decodeOptionalInput(
        map['initialRecoveryZone'],
        pulumi.decodeString,
      ),
      primaryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['primaryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      primaryFabricLocation: pulumi.decodeOptionalInput(
        map['primaryFabricLocation'],
        pulumi.decodeString,
      ),
      primaryZone: pulumi.decodeOptionalInput(
        map['primaryZone'],
        pulumi.decodeString,
      ),
      recoveryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['recoveryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      recoveryFabricLocation: pulumi.decodeOptionalInput(
        map['recoveryFabricLocation'],
        pulumi.decodeString,
      ),
      recoveryZone: pulumi.decodeOptionalInput(
        map['recoveryZone'],
        pulumi.decodeString,
      ),
    );
  }
}
