// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Namespace replication properties
class const NamespaceReplicaLocationResponse({
  /// Azure regions where a replica of the namespace is maintained
  final pulumi.Input<String?>? locationName,

  /// GeoDR Role Types
  final pulumi.Input<String?>? roleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationName': ?locationName,
      'roleType': ?roleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationName: pulumi.decodeOptionalInput(
        map['locationName'],
        pulumi.decodeString,
      ),
      roleType: pulumi.decodeOptionalInput(
        map['roleType'],
        pulumi.decodeString,
      ),
    );
  }
}
