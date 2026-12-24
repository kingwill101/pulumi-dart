// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_namespaces_result_public_endpoint_params.dart';

class const GetAiSearchNamespacesResult({
  required final pulumi.Input<String> createdAt,

  /// Optional description for the namespace. Max 256 characters.
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> publicEndpointId,
  required final pulumi.Input<GetAiSearchNamespacesResultPublicEndpointParams>
  publicEndpointParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'id': id,
      'name': name,
      'publicEndpointId': publicEndpointId,
      'publicEndpointParams':
          pulumi.Input.mapInputValue<
            GetAiSearchNamespacesResultPublicEndpointParams,
            Map<String, dynamic>
          >(publicEndpointParams, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicEndpointId: pulumi.decodeInput(
        map['publicEndpointId'],
        pulumi.decodeString,
      ),
      publicEndpointParams: pulumi.decodeObjectInput(
        map['publicEndpointParams'],
        GetAiSearchNamespacesResultPublicEndpointParams.fromMap,
      ),
    );
  }
}
