// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'method_map.dart';
import 'options.dart';

/// CollectionOverride allows resource handling overrides for specific resources within a BaseType
class const CollectionOverride({
  /// The collection that identifies this resource within its service.
  final pulumi.Input<String?>? collection,

  /// Custom verb method mappings to support unordered list API mappings.
  final pulumi.Input<MethodMap?>? methodMap,

  /// The options to apply to this resource-level override
  final pulumi.Input<Options?>? options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collection': ?collection,
      'methodMap':
          ?pulumi.Input.mapOptionalInputValue<MethodMap, Map<String, dynamic>>(
            methodMap,
            (value) => value.toMap(),
          ),
      'options':
          ?pulumi.Input.mapOptionalInputValue<Options, Map<String, dynamic>>(
            options,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeOptionalInput(
        map['collection'],
        pulumi.decodeString,
      ),
      methodMap: pulumi.decodeOptionalObjectInput(
        map['methodMap'],
        MethodMap.fromMap,
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        Options.fromMap,
      ),
    );
  }
}
