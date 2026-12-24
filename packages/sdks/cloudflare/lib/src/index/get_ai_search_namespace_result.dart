// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_namespace_filter.dart';
import 'get_ai_search_namespace_public_endpoint_params.dart';

/// Result data returned by getAiSearchNamespace.
class const GetAiSearchNamespaceResult({
  final String? accountId,
  final String? createdAt,

  /// Optional description for the namespace. Max 256 characters.
  final String? description,
  final GetAiSearchNamespaceFilter? filter,

  /// The ID of this resource.
  final String? id,
  final String? name,
  final String? publicEndpointId,
  final GetAiSearchNamespacePublicEndpointParams? publicEndpointParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'name': ?name,
      'publicEndpointId': ?publicEndpointId,
      'publicEndpointParams': ?publicEndpointParams?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetAiSearchNamespaceFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicEndpointId: pulumi.decodeOptional(
        map['publicEndpointId'],
        pulumi.decodeString,
      ),
      publicEndpointParams: pulumi.decodeNullableObject(
        map['publicEndpointParams'],
        GetAiSearchNamespacePublicEndpointParams.fromMap,
      ),
    );
  }
}
