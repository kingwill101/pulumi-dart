// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getReference.
class const GetReferenceResult({
  /// Optional. A human-readable description of this reference.
  final String? description,

  /// The resource id of this reference. Values must match the regular expression [\w\s\-.]+.
  final String? name,

  /// The id of the resource to which this reference refers. Must be the id of a resource that exists in the parent environment and is of the given resource_type.
  final String? refers,

  /// The type of resource referred to by this reference. Valid values are 'KeyStore' or 'TrustStore'.
  final String? resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'refers': ?refers,
      'resourceType': ?resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      refers: pulumi.decodeOptional(map['refers'], pulumi.decodeString),
      resourceType: pulumi.decodeOptional(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
