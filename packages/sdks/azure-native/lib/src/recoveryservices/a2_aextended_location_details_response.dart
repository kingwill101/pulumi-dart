// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';

/// ExtendedLocation details data.
class const A2AExtendedLocationDetailsResponse({
  /// The primary ExtendedLocation.
  final pulumi.Input<ExtendedLocationResponse?>? primaryExtendedLocation,

  /// The recovery ExtendedLocation.
  final pulumi.Input<ExtendedLocationResponse?>? recoveryExtendedLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(primaryExtendedLocation, (value) => value.toMap()),
      'recoveryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(recoveryExtendedLocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['primaryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      recoveryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['recoveryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
    );
  }
}
