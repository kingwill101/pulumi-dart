// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of a stretched cluster.
class const StretchedClusterConfigResponse({
  /// Zone that will remain operational when connection between the two zones is lost. Specify the resource name of a zone that belongs to the region of the private cloud. For example: `projects/{project}/locations/europe-west3-a` where `{project}` can either be a project number or a project ID.
  required final pulumi.Input<String> preferredLocation,

  /// Additional zone for a higher level of availability and load balancing. Specify the resource name of a zone that belongs to the region of the private cloud. For example: `projects/{project}/locations/europe-west3-b` where `{project}` can either be a project number or a project ID.
  required final pulumi.Input<String> secondaryLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preferredLocation': preferredLocation,
      'secondaryLocation': secondaryLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preferredLocation: pulumi.decodeInput(
        map['preferredLocation'],
        pulumi.decodeString,
      ),
      secondaryLocation: pulumi.decodeInput(
        map['secondaryLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
