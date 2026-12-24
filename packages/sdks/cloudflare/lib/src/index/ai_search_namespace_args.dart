// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_search_namespace_public_endpoint_params.dart';

/// {@template pulumi_index_ai_search_namespace_ai_search_namespace_args_doc}
/// The set of arguments for AiSearchNamespace.
/// {@endtemplate}
/// {@macro pulumi_index_ai_search_namespace_ai_search_namespace_args_doc}
class const AiSearchNamespaceArgs({
  required final pulumi.Input<String> accountId,

  /// Optional description for the namespace. Max 256 characters.
  final pulumi.Input<String?>? description,
  required final pulumi.Input<String> name,
  final pulumi.Input<AiSearchNamespacePublicEndpointParams?>?
  publicEndpointParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'name': name,
      'publicEndpointParams':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchNamespacePublicEndpointParams,
            Map<String, dynamic>
          >(publicEndpointParams, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicEndpointParams: pulumi.decodeOptionalObjectInput(
        map['publicEndpointParams'],
        AiSearchNamespacePublicEndpointParams.fromMap,
      ),
    );
  }
}
