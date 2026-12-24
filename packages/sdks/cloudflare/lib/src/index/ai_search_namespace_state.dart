// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_search_namespace_public_endpoint_params.dart';

/// Input properties used for looking up and filtering AiSearchNamespace resources.
class const AiSearchNamespaceState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Optional description for the namespace. Max 256 characters.
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? publicEndpointId,
  final pulumi.Input<AiSearchNamespacePublicEndpointParams?>?
  publicEndpointParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'name': ?name,
      'publicEndpointId': ?publicEndpointId,
      'publicEndpointParams':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchNamespacePublicEndpointParams,
            Map<String, dynamic>
          >(publicEndpointParams, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicEndpointId: pulumi.decodeOptionalInput(
        map['publicEndpointId'],
        pulumi.decodeString,
      ),
      publicEndpointParams: pulumi.decodeOptionalObjectInput(
        map['publicEndpointParams'],
        AiSearchNamespacePublicEndpointParams.fromMap,
      ),
    );
  }
}
