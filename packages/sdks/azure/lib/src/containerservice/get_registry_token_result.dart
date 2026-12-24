// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegistryToken.
class const GetRegistryTokenResult({
  final String? containerRegistryName,

  /// Whether this Token is enabled.
  final bool? enabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? resourceGroupName,

  /// The Scope Map ID used by the token.
  final String? scopeMapId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistryName': ?containerRegistryName,
      'enabled': ?enabled,
      'id': ?id,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'scopeMapId': ?scopeMapId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryName: pulumi.decodeOptional(
        map['containerRegistryName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeMapId: pulumi.decodeOptional(map['scopeMapId'], pulumi.decodeString),
    );
  }
}
