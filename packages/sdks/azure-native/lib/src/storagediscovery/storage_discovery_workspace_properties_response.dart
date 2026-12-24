// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_discovery_scope_response.dart';

/// Storage Discovery Workspace Properties
class StorageDiscoveryWorkspacePropertiesResponse {
  /// The description of the storage discovery workspace
  final pulumi.Input<String?>? description;

  /// The status of the last operation.
  final pulumi.Input<String> provisioningState;

  /// The scopes of the storage discovery workspace.
  final pulumi.Input<List<StorageDiscoveryScopeResponse>> scopes;

  /// The storage discovery sku
  final pulumi.Input<String?>? sku;

  /// The view level storage discovery data estate
  final pulumi.Input<List<String>> workspaceRoots;

  /// Creates a new [StorageDiscoveryWorkspacePropertiesResponse].
  /// [description] The description of the storage discovery workspace
  /// [provisioningState] The status of the last operation.
  /// [scopes] The scopes of the storage discovery workspace.
  /// [sku] The storage discovery sku
  /// [workspaceRoots] The view level storage discovery data estate
  new({
    this.description,
    required this.provisioningState,
    required this.scopes,
    pulumi.Input<String?>? sku,
    required this.workspaceRoots,
  }) : sku = sku ?? pulumi.Input.fromValue('Standard');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'provisioningState': provisioningState,
      'scopes':
          pulumi.Input.mapInputValue<
            List<StorageDiscoveryScopeResponse>,
            List<Map<String, dynamic>>
          >(
            scopes,
            (value) =>
                pulumi.Input.encodeList<
                  StorageDiscoveryScopeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sku': ?sku,
      'workspaceRoots': workspaceRoots,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeObjectList(
          value,
          StorageDiscoveryScopeResponse.fromMap,
        ),
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      workspaceRoots: pulumi.decodeInput(
        map['workspaceRoots'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
