// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Relationship properties
class const RelationshipPropertiesResponse({
  /// Resource name of the child entity
  required final pulumi.Input<String> childEntityName,

  /// Date when the relationship was (soft-)deleted
  required final pulumi.Input<String> deletionDate,

  /// Discovered by which discovery rule. If set, the relationship cannot be deleted manually.
  required final pulumi.Input<String> discoveredBy,

  /// Display name
  final pulumi.Input<String?>? displayName,

  /// Optional set of labels (key-value pairs)
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource name of the parent entity
  required final pulumi.Input<String> parentEntityName,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childEntityName': childEntityName,
      'deletionDate': deletionDate,
      'discoveredBy': discoveredBy,
      'displayName': ?displayName,
      'labels': ?labels,
      'parentEntityName': parentEntityName,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childEntityName: pulumi.decodeInput(
        map['childEntityName'],
        pulumi.decodeString,
      ),
      deletionDate: pulumi.decodeInput(
        map['deletionDate'],
        pulumi.decodeString,
      ),
      discoveredBy: pulumi.decodeInput(
        map['discoveredBy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parentEntityName: pulumi.decodeInput(
        map['parentEntityName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
