import 'constants.dart';
import 'asset_archive.dart';
import 'input.dart';
import 'object_serialization.dart';
import 'output.dart';
import 'unknown_values.dart';

import 'package:protobuf/well_known_types/google/protobuf/struct.pb.dart';

import 'resource/resource.dart';
import 'resource/custom_resource.dart';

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
  }) async {
    final struct = Struct();
    for (final entry in input.entries) {
      struct.fields[entry.key] = await toValue(
        entry.value,
        collapseUnknownCollections: collapseUnknownCollections,
      );
    }
    return struct;
  }

  /// Converts a Dart value into protobuf [Value].
  static Future<Value> toValue(
    dynamic value, {
    bool collapseUnknownCollections = true,
  }) async {
    final result = Value();

    if (value == null) {
      result.nullValue = NullValue.NULL_VALUE;
      return result;
    }

    if (value is Output) {
      final data = await value.getData();
      if (!data.isKnown) {
        result.stringValue = unknownSentinelForOutput(value);
        return result;
      }

      final inner = await toValue(
        data.value,
        collapseUnknownCollections: collapseUnknownCollections,
      );
      if (!data.isSecret) {
        return inner;
      }

      final secret = Struct()
        ..fields[Constants.specialSigKey] = (Value()
          ..stringValue = Constants.specialSecretSig)
        ..fields[Constants.valueName] = inner;
      result.structValue = secret;
      return result;
    }

    if (value is Input) {
      return toValue(
        value.toOutput(),
        collapseUnknownCollections: collapseUnknownCollections,
      );
    }

    if (value is Resource) {
      final urn = await value.urn.getValue();
      final resourceRef = Struct()
        ..fields[Constants.specialSigKey] = (Value()
          ..stringValue = Constants.specialResourceSig)
        ..fields[Constants.resourceUrnName] = (Value()..stringValue = urn);

      // Resource references for custom resources must always carry the ID
      // field. During preview an empty ID represents an unknown ID.
      if (value is CustomResource) {
        final id = await value.id.getData();
        resourceRef.fields[Constants.resourceIdName] = Value()
          ..stringValue = id.isKnown
              ? id.value ?? Constants.unknownValue
              : Constants.unknownValue;
      }

      result.structValue = resourceRef;
      return result;
    }

    if (value is AssetOrArchive) {
      final encoded = Struct()
        ..fields[Constants.specialSigKey] = Value()
        ..fields[Constants.specialSigKey]!.stringValue = value is Asset
            ? Constants.specialAssetSig
            : Constants.specialArchiveSig;

      switch (value) {
        case FileAsset(:final path) || FileArchive(:final path):
          encoded.fields[Constants.assetOrArchivePathName] = Value()
            ..stringValue = path;
        case StringAsset(:final content) || Base64Asset(:final content):
          encoded.fields[Constants.assetTextName] = Value()
            ..stringValue = content;
        case RemoteAsset(:final url) || RemoteArchive(:final url):
          encoded.fields[Constants.assetOrArchiveUriName] = Value()
            ..stringValue = url;
        case AssetArchive(:final assets):
          encoded.fields[Constants.archiveAssetsName] = await toValue(
            assets,
            collapseUnknownCollections: collapseUnknownCollections,
          );
      }

      result.structValue = encoded;
      return result;
    }

    if (value is bool) {
      result.boolValue = value;
      return result;
    }

    if (value is int) {
      result.numberValue = value.toDouble();
      return result;
    }

    if (value is double) {
      result.numberValue = value;
      return result;
    }

    if (value is String) {
      result.stringValue = value;
      return result;
    }

    if (value is Iterable) {
      final list = ListValue();
      var hasUnknownDescendant = false;
      for (final item in value) {
        final serialized = await toValue(
          item,
          collapseUnknownCollections: collapseUnknownCollections,
        );
        if (containsUnknownWireValue(serialized)) {
          hasUnknownDescendant = true;
        }
        list.values.add(serialized);
      }
      if (collapseUnknownCollections && hasUnknownDescendant) {
        result.stringValue = Constants.unknownArrayValue;
        return result;
      }
      result.listValue = list;
      return result;
    }

    if (value is Map) {
      final struct = Struct();
      var hasUnknownDescendant = false;
      for (final entry in value.entries) {
        final key = entry.key.toString();
        final serialized = await toValue(
          entry.value,
          collapseUnknownCollections: collapseUnknownCollections,
        );
        if (containsUnknownWireValue(serialized)) {
          hasUnknownDescendant = true;
        }
        struct.fields[key] = serialized;
      }
      if (collapseUnknownCollections && hasUnknownDescendant) {
        result.stringValue = Constants.unknownObjectValue;
        return result;
      }
      result.structValue = struct;
      return result;
    }

    final objectMap = tryPulumiObjectToMap(value);
    if (objectMap != null) {
      return toValue(
        objectMap,
        collapseUnknownCollections: collapseUnknownCollections,
      );
    }

    // Fallback: provider protobuf structs can always carry strings.
    result.stringValue = value.toString();
    return result;
  }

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
