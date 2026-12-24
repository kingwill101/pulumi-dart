// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes related incident information for the bookmark
class const IncidentInfoResponse({
  /// Incident Id
  final pulumi.Input<String?>? incidentId,

  /// Relation Name
  final pulumi.Input<String?>? relationName,

  /// The severity of the incident
  final pulumi.Input<String?>? severity,

  /// The title of the incident
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'incidentId': ?incidentId,
      'relationName': ?relationName,
      'severity': ?severity,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      incidentId: pulumi.decodeOptionalInput(
        map['incidentId'],
        pulumi.decodeString,
      ),
      relationName: pulumi.decodeOptionalInput(
        map['relationName'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
