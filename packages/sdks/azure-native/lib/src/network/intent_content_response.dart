// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iptraffic_response.dart';

/// Intent information.
class const IntentContentResponse({
  final pulumi.Input<String?>? description,

  /// Destination resource id of the intent.
  required final pulumi.Input<String> destinationResourceId,

  /// IP traffic information.
  required final pulumi.Input<IPTrafficResponse> ipTraffic,

  /// Source resource id of the intent.
  required final pulumi.Input<String> sourceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationResourceId': destinationResourceId,
      'ipTraffic':
          pulumi.Input.mapInputValue<IPTrafficResponse, Map<String, dynamic>>(
            ipTraffic,
            (value) => value.toMap(),
          ),
      'sourceResourceId': sourceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationResourceId: pulumi.decodeInput(
        map['destinationResourceId'],
        pulumi.decodeString,
      ),
      ipTraffic: pulumi.decodeObjectInput(
        map['ipTraffic'],
        IPTrafficResponse.fromMap,
      ),
      sourceResourceId: pulumi.decodeInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
