// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_chain.dart';
import 'frontend.dart';

/// Cardinality properties
class const Cardinality({
  /// The backend broker desired properties
  required final pulumi.Input<BackendChain> backendChain,

  /// The frontend broker desired properties
  required final pulumi.Input<Frontend> frontend,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendChain':
          pulumi.Input.mapInputValue<BackendChain, Map<String, dynamic>>(
            backendChain,
            (value) => value.toMap(),
          ),
      'frontend': pulumi.Input.mapInputValue<Frontend, Map<String, dynamic>>(
        frontend,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendChain: pulumi.decodeObjectInput(
        map['backendChain'],
        BackendChain.fromMap,
      ),
      frontend: pulumi.decodeObjectInput(map['frontend'], Frontend.fromMap),
    );
  }
}
