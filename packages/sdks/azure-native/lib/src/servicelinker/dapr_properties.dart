// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_metadata.dart';

/// Indicates some additional properties for dapr client type
class const DaprProperties({
  /// The dapr component type
  final pulumi.Input<String?>? componentType,

  /// Additional dapr metadata
  final pulumi.Input<List<DaprMetadata>?>? metadata,

  /// The dapr component scopes
  final pulumi.Input<List<String>?>? scopes,

  /// The name of a secret store dapr to retrieve secret
  final pulumi.Input<String?>? secretStoreComponent,

  /// The dapr component version
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentType': ?componentType,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaprMetadata>,
            List<Map<String, dynamic>>
          >(
            metadata,
            (value) =>
                pulumi.Input.encodeList<DaprMetadata, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'scopes': ?scopes,
      'secretStoreComponent': ?secretStoreComponent,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentType: pulumi.decodeOptionalInput(
        map['componentType'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeObjectList(value, DaprMetadata.fromMap),
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secretStoreComponent: pulumi.decodeOptionalInput(
        map['secretStoreComponent'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
