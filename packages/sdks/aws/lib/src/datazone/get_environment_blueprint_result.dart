// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEnvironmentBlueprint.
class const GetEnvironmentBlueprintResult({
  /// Provider of the blueprint
  final String? blueprintProvider,

  /// Description of the blueprint
  final String? description,
  final String? domainId,

  /// ID of the environment blueprint
  final String? id,
  final bool? managed,
  final String? name,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueprintProvider': ?blueprintProvider,
      'description': ?description,
      'domainId': ?domainId,
      'id': ?id,
      'managed': ?managed,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueprintProvider: pulumi.decodeOptional(
        map['blueprintProvider'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      domainId: pulumi.decodeOptional(map['domainId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managed: pulumi.decodeOptional(map['managed'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
