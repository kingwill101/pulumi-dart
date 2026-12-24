// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iptraffic.dart';

/// Represents the Reachability Analysis Intent properties.
class const ReachabilityAnalysisIntentProperties({
  final pulumi.Input<String?>? description,

  /// Destination resource id to verify the reachability path of.
  required final pulumi.Input<String> destinationResourceId,

  /// IP traffic information.
  required final pulumi.Input<IPTraffic> ipTraffic,

  /// Source resource id to verify the reachability path of.
  required final pulumi.Input<String> sourceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationResourceId': destinationResourceId,
      'ipTraffic': pulumi.Input.mapInputValue<IPTraffic, Map<String, dynamic>>(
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
      ipTraffic: pulumi.decodeObjectInput(map['ipTraffic'], IPTraffic.fromMap),
      sourceResourceId: pulumi.decodeInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
