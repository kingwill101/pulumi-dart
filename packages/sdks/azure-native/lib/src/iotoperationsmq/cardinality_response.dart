// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_chain_response.dart';
import 'frontend_response.dart';

/// Cardinality properties
class const CardinalityResponse({
  /// The backend broker desired properties
  required final pulumi.Input<BackendChainResponse> backendChain,

  /// The frontend broker desired properties
  required final pulumi.Input<FrontendResponse> frontend,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendChain':
          pulumi.Input.mapInputValue<
            BackendChainResponse,
            Map<String, dynamic>
          >(backendChain, (value) => value.toMap()),
      'frontend':
          pulumi.Input.mapInputValue<FrontendResponse, Map<String, dynamic>>(
            frontend,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendChain: pulumi.decodeObjectInput(
        map['backendChain'],
        BackendChainResponse.fromMap,
      ),
      frontend: pulumi.decodeObjectInput(
        map['frontend'],
        FrontendResponse.fromMap,
      ),
    );
  }
}
