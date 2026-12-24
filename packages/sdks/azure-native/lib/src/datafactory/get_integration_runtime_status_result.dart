// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIntegrationRuntimeStatus.
class const GetIntegrationRuntimeStatusResult({
  /// The integration runtime name.
  final String? name,

  /// Integration runtime properties.
  final dynamic properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'properties': ?properties};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
    );
  }
}
