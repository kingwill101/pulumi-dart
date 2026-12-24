// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrivateCloudManagementClusterStretchedClusterConfig({
  /// Zone that will remain operational when connection between the two zones is lost.
  /// Specify the zone in the following format: projects/{project}/locations/{location}.
  final pulumi.Input<String?>? preferredLocation,

  /// Additional zone for a higher level of availability and load balancing.
  /// Specify the zone in the following format: projects/{project}/locations/{location}.
  final pulumi.Input<String?>? secondaryLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preferredLocation': ?preferredLocation,
      'secondaryLocation': ?secondaryLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preferredLocation: pulumi.decodeOptionalInput(
        map['preferredLocation'],
        pulumi.decodeString,
      ),
      secondaryLocation: pulumi.decodeOptionalInput(
        map['secondaryLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
