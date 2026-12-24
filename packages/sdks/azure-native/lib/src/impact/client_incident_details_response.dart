// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Client incident details ex: incidentId , incident source
class const ClientIncidentDetailsResponse({
  /// Client incident id. ex : id of the incident created to investigate and address the impact if any.
  final pulumi.Input<String?>? clientIncidentId,

  /// Client incident source. ex : source system name where the incident is created
  final pulumi.Input<String?>? clientIncidentSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIncidentId': ?clientIncidentId,
      'clientIncidentSource': ?clientIncidentSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIncidentId: pulumi.decodeOptionalInput(
        map['clientIncidentId'],
        pulumi.decodeString,
      ),
      clientIncidentSource: pulumi.decodeOptionalInput(
        map['clientIncidentSource'],
        pulumi.decodeString,
      ),
    );
  }
}
