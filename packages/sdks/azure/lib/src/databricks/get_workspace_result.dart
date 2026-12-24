// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workspace_custom_parameter.dart';
import 'get_workspace_enhanced_security_compliance.dart';
import 'get_workspace_managed_disk_identity.dart';
import 'get_workspace_storage_account_identity.dart';

/// Result data returned by getWorkspace.
class const GetWorkspaceResult({
  /// A `customParameters` block as documented below.
  /// *
  final List<GetWorkspaceCustomParameter>? customParameters,

  /// An `enhancedSecurityCompliance` block as documented below.
  final List<GetWorkspaceEnhancedSecurityCompliance>?
  enhancedSecurityCompliances,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure location where the Databricks Workspace exists.
  final String? location,

  /// A `managedDiskIdentity` block as documented below.
  final List<GetWorkspaceManagedDiskIdentity>? managedDiskIdentities,
  final String? name,
  final String? resourceGroupName,

  /// SKU of this Databricks Workspace.
  final String? sku,

  /// A `storageAccountIdentity` block as documented below.
  final List<GetWorkspaceStorageAccountIdentity>? storageAccountIdentities,

  /// A mapping of tags to assign to the Databricks Workspace.
  final Map<String, String>? tags,

  /// Unique ID of this Databricks Workspace in Databricks management plane.
  final String? workspaceId,

  /// URL this Databricks Workspace is accessible on.
  final String? workspaceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customParameters': ?switch (customParameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkspaceCustomParameter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enhancedSecurityCompliances': ?switch (enhancedSecurityCompliances) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkspaceEnhancedSecurityCompliance,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'managedDiskIdentities': ?switch (managedDiskIdentities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkspaceManagedDiskIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku,
      'storageAccountIdentities': ?switch (storageAccountIdentities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkspaceStorageAccountIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'workspaceId': ?workspaceId,
      'workspaceUrl': ?workspaceUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customParameters: pulumi.decodeOptional(
        map['customParameters'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkspaceCustomParameter.fromMap),
      ),
      enhancedSecurityCompliances: pulumi.decodeOptional(
        map['enhancedSecurityCompliances'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkspaceEnhancedSecurityCompliance.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedDiskIdentities: pulumi.decodeOptional(
        map['managedDiskIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkspaceManagedDiskIdentity.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      storageAccountIdentities: pulumi.decodeOptional(
        map['storageAccountIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkspaceStorageAccountIdentity.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
      workspaceUrl: pulumi.decodeOptional(
        map['workspaceUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
