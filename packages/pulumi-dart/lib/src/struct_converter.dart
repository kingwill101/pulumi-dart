import 'package:protobuf/well_known_types/google/protobuf/struct.pb.dart';

import 'constants.dart';
import 'property_encoder.dart';

/// {@template pulumi.struct_converter.summary}
/// Converts between Dart values and protobuf `Struct`/`Value`.
///
/// This converter is used in monitor/engine/callback RPC request-response
/// paths and preserves Pulumi secret/resource reference conventions.
/// {@endtemplate}
///
class StructConverter {
  /// Converts a map into protobuf [Struct].
  static Future<Struct> toStruct(
    Map<String, dynamic> input, {
    bool collapseUnknownCollections = true,
  }) => PropertyEncoder.rpc(
    collapseUnknownCollections: collapseUnknownCollections,
  ).toStruct(input);

  /// Converts a Dart value into protobuf [Value].
  static Future<Value> toValue(
    dynamic value, {
    bool collapseUnknownCollections = true,
  }) => PropertyEncoder.rpc(
    collapseUnknownCollections: collapseUnknownCollections,
  ).toValue(value);

  /// Converts protobuf [Struct] to a Dart map.
  static Map<String, dynamic> fromStruct(Struct value) {
    return value.fields.map((key, v) => MapEntry(key, fromValue(v)));
  }

  /// Converts protobuf [Value] to a Dart value.
  static dynamic fromValue(Value value) => switch (value.whichKind()) {
    .nullValue || .notSet => null,
    .boolValue => value.boolValue,
    .numberValue => value.numberValue,
    .stringValue => value.stringValue,
    .listValue => value.listValue.values.map(fromValue).toList(),
    .structValue => _unwrapSecret(fromStruct(value.structValue)),
  };

  static dynamic _unwrapSecret(Map<String, dynamic> map) =>
      map[Constants.specialSigKey] == Constants.specialSecretSig
      ? map[Constants.valueName]
      : map;
}
