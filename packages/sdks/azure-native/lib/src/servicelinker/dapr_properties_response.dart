// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_metadata_response.dart';

/// Indicates some additional properties for dapr client type
class const DaprPropertiesResponse({
  /// The direction supported by the dapr binding component
  required final pulumi.Input<String> bindingComponentDirection,

  /// The dapr component type
  final pulumi.Input<String?>? componentType,

  /// Additional dapr metadata
  final pulumi.Input<List<DaprMetadataResponse>?>? metadata,

  /// The runtime version supported by the properties
  required final pulumi.Input<String> runtimeVersion,

  /// The dapr component scopes
  final pulumi.Input<List<String>?>? scopes,

  /// The name of a secret store dapr to retrieve secret
  final pulumi.Input<String?>? secretStoreComponent,

  /// The dapr component version
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingComponentDirection': bindingComponentDirection,
      'componentType': ?componentType,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaprMetadataResponse>,
            List<Map<String, dynamic>>
          >(
            metadata,
            (value) =>
                pulumi.Input.encodeList<
                  DaprMetadataResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runtimeVersion': runtimeVersion,
      'scopes': ?scopes,
      'secretStoreComponent': ?secretStoreComponent,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingComponentDirection: pulumi.decodeInput(
        map['bindingComponentDirection'],
        pulumi.decodeString,
      ),
      componentType: pulumi.decodeOptionalInput(
        map['componentType'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeObjectList(value, DaprMetadataResponse.fromMap),
      ),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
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
