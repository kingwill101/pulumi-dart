// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'online_experimentation_workspace_properties.dart';
import 'online_experimentation_workspace_sku.dart';

/// {@template pulumi_onlineexperimentation_online_experimentation_workspace_args_doc}
/// The set of arguments for OnlineExperimentationWorkspace.
/// {@endtemplate}
/// {@macro pulumi_onlineexperimentation_online_experimentation_workspace_args_doc}
class const OnlineExperimentationWorkspaceArgs({
  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource-specific properties for this resource.
  final pulumi.Input<OnlineExperimentationWorkspaceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU (Stock Keeping Unit) assigned to this resource.
  final pulumi.Input<OnlineExperimentationWorkspaceSku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the OnlineExperimentationWorkspace
  final pulumi.Input<String?>? workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            OnlineExperimentationWorkspaceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            OnlineExperimentationWorkspaceSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'workspaceName': ?workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        OnlineExperimentationWorkspaceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        OnlineExperimentationWorkspaceSku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeOptionalInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
