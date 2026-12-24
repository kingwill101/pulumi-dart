// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'method_map_response.dart';
import 'options_response.dart';

/// CollectionOverride allows resource handling overrides for specific resources within a BaseType
class const CollectionOverrideResponse({
  /// The collection that identifies this resource within its service.
  required final pulumi.Input<String> collection,

  /// Custom verb method mappings to support unordered list API mappings.
  required final pulumi.Input<MethodMapResponse> methodMap,

  /// The options to apply to this resource-level override
  required final pulumi.Input<OptionsResponse> options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collection': collection,
      'methodMap':
          pulumi.Input.mapInputValue<MethodMapResponse, Map<String, dynamic>>(
            methodMap,
            (value) => value.toMap(),
          ),
      'options':
          pulumi.Input.mapInputValue<OptionsResponse, Map<String, dynamic>>(
            options,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeInput(map['collection'], pulumi.decodeString),
      methodMap: pulumi.decodeObjectInput(
        map['methodMap'],
        MethodMapResponse.fromMap,
      ),
      options: pulumi.decodeObjectInput(
        map['options'],
        OptionsResponse.fromMap,
      ),
    );
  }
}
