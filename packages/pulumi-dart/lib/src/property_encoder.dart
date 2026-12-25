import 'package:protobuf/well_known_types/google/protobuf/struct.pb.dart';

import 'asset_archive.dart';
import 'constants.dart';
import 'input.dart';
import 'object_serialization.dart';
import 'output.dart';
import 'resource/custom_resource.dart';
import 'resource/resource.dart';
import 'unknown_values.dart';

/// Recursively encodes properties with the same wire rules at every depth.
final class PropertyEncoder {
  const PropertyEncoder.resource() : _rpc = false, _collapseUnknowns = true;
  const PropertyEncoder.rpc({required bool collapseUnknownCollections})
    : _rpc = true,
      _collapseUnknowns = collapseUnknownCollections;

  final bool _rpc;
  final bool _collapseUnknowns;

  // The top-level property bag always retains its individual fields.
  Future<Struct> toStruct(Map<String, dynamic> properties) async {
    final result = Struct();
    for (final entry in properties.entries) {
      result.fields[entry.key] = await toValue(entry.value);
    }
    return result;
  }

  Future<Value> toValue(dynamic value) async => switch (value) {
    null => Value(nullValue: NullValue.NULL_VALUE),
    Output output => _output(output),
    Input input => toValue(input.toOutput()),
    Resource resource => _reference(resource),
    AssetOrArchive asset => _asset(asset),
    bool flag => Value(boolValue: flag),
    num number => Value(numberValue: number.toDouble()),
    String text => Value(stringValue: text),
    Iterable items when _rpc => _list(items),
    Map fields => _map(fields),
    Iterable items => _list(items),
    _ => _object(value),
  };

  Future<Value> _output(Output output) async {
    final data = await output.getData();
    if (!data.isKnown) {
      return Value(stringValue: unknownSentinelForOutput(output));
    }
    final inner = await toValue(data.value);
    if (!data.isSecret) return inner;
    return Value(
      structValue: Struct()
        ..fields[Constants.specialSigKey] = Value(
          stringValue: Constants.specialSecretSig,
        )
        ..fields[Constants.valueName] = inner,
    );
  }

  Future<Value> _reference(Resource resource) async {
    final urn = await resource.urn.getValue();
    final reference = Struct()
      ..fields[Constants.specialSigKey] = Value(
        stringValue: Constants.specialResourceSig,
      )
      ..fields[Constants.resourceUrnName] = Value(stringValue: urn);
    if (resource is CustomResource) {
      // Pulumi distinguishes a missing ID (component) from an unknown ID
      // (custom resource). Both encodings below decode as computed IDs.
      // The empty string matches Serializer and keeps enclosing lists intact.
      final id = await resource.id.getData();
      final unknown = _rpc ? Constants.unknownValue : '';
      reference.fields[Constants.resourceIdName] = Value(
        stringValue: id.isKnown ? id.value ?? unknown : unknown,
      );
    }
    return Value(structValue: reference);
  }

  Future<Value> _asset(AssetOrArchive asset) async {
    final encoded = Struct();
    encoded.fields[Constants.specialSigKey] = Value(
      stringValue: asset is Asset
          ? Constants.specialAssetSig
          : Constants.specialArchiveSig,
    );
    switch (asset) {
      case FileAsset(:final path) || FileArchive(:final path):
        encoded.fields[Constants.assetOrArchivePathName] = Value(
          stringValue: path,
        );
      case StringAsset(:final content) || Base64Asset(:final content):
        encoded.fields[Constants.assetTextName] = Value(stringValue: content);
      case RemoteAsset(:final url) || RemoteArchive(:final url):
        encoded.fields[Constants.assetOrArchiveUriName] = Value(
          stringValue: url,
        );
      case AssetArchive(:final assets):
        encoded.fields[Constants.archiveAssetsName] = await toValue(assets);
    }
    return Value(structValue: encoded);
  }

  Future<Value> _map(Map fields) async {
    final result = Struct();
    var unknown = false;
    for (final entry in fields.entries) {
      final key = _rpc ? entry.key.toString() : null;
      final item = await toValue(entry.value);
      unknown =
          unknown || (_collapseUnknowns && containsUnknownWireValue(item));
      result.fields[key ?? entry.key.toString()] = item;
    }
    return unknown
        ? Value(stringValue: Constants.unknownObjectValue)
        : Value(structValue: result);
  }

  Future<Value> _list(Iterable items) async {
    final result = ListValue();
    var unknown = false;
    for (final value in items) {
      final item = await toValue(value);
      unknown =
          unknown || (_collapseUnknowns && containsUnknownWireValue(item));
      result.values.add(item);
    }
    return unknown
        ? Value(stringValue: Constants.unknownArrayValue)
        : Value(listValue: result);
  }

  Future<Value> _object(dynamic value) async {
    final fields = tryPulumiObjectToMap(value);
    if (fields != null) return toValue(fields);
    return Value(stringValue: value.toString());
  }
}
