// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getService.
class const GetServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The unique resource identifier of the database account.
  final String? id,

  /// The name of the database account.
  final String? name,

  /// Services response resource.
  final dynamic properties,

  /// The type of Azure resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
