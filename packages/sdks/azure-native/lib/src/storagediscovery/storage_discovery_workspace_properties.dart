// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_discovery_scope.dart';

/// Storage Discovery Workspace Properties
class StorageDiscoveryWorkspaceProperties {
  /// The description of the storage discovery workspace
  final pulumi.Input<String?>? description;

  /// The scopes of the storage discovery workspace.
  final pulumi.Input<List<StorageDiscoveryScope>> scopes;

  /// The storage discovery sku
  final pulumi.Input<dynamic>? sku;

  /// The view level storage discovery data estate
  final pulumi.Input<List<String>> workspaceRoots;

  /// Creates a new [StorageDiscoveryWorkspaceProperties].
  /// [description] The description of the storage discovery workspace
  /// [scopes] The scopes of the storage discovery workspace.
  /// [sku] The storage discovery sku
  /// [workspaceRoots] The view level storage discovery data estate
  new({
    this.description,
    required this.scopes,
    pulumi.Input<dynamic>? sku,
    required this.workspaceRoots,
  }) : sku = sku ?? pulumi.Input.fromValue('Standard');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'scopes':
          pulumi.Input.mapInputValue<
            List<StorageDiscoveryScope>,
            List<Map<String, dynamic>>
          >(
            scopes,
            (value) =>
                pulumi.Input.encodeList<
                  StorageDiscoveryScope,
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
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) =>
            pulumi.decodeObjectList(value, StorageDiscoveryScope.fromMap),
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], (value) => value),
      workspaceRoots: pulumi.decodeInput(
        map['workspaceRoots'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
