// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides information about the origin of a relationship.
class const RelationshipOriginInformationResponse({
  /// The name of the discovery engine that created the relationship.
  required final pulumi.Input<String> discoveryEngine,

  /// Identifies the origin type of the relationship.
  required final pulumi.Input<String> relationshipOriginType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveryEngine': discoveryEngine,
      'relationshipOriginType': relationshipOriginType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveryEngine: pulumi.decodeInput(
        map['discoveryEngine'],
        pulumi.decodeString,
      ),
      relationshipOriginType: pulumi.decodeInput(
        map['relationshipOriginType'],
        pulumi.decodeString,
      ),
    );
  }
}
