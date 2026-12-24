// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iptraffic_response.dart';

/// Represents the Reachability Analysis Intent properties.
class const ReachabilityAnalysisIntentPropertiesResponse({
  final pulumi.Input<String?>? description,

  /// Destination resource id to verify the reachability path of.
  required final pulumi.Input<String> destinationResourceId,

  /// IP traffic information.
  required final pulumi.Input<IPTrafficResponse> ipTraffic,

  /// Provisioning states of a resource.
  required final pulumi.Input<String> provisioningState,

  /// Source resource id to verify the reachability path of.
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
      'provisioningState': provisioningState,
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
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
