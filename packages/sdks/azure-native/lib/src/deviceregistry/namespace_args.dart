// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'messaging.dart';
import 'system_assigned_service_identity.dart';

/// {@template pulumi_deviceregistry_namespace_args_doc}
/// The set of arguments for Namespace.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_namespace_args_doc}
class const NamespaceArgs({
  /// The managed service identities assigned to this resource.
  final pulumi.Input<SystemAssignedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Assigned and unassigned messaging endpoints.
  final pulumi.Input<Messaging?>? messaging,

  /// The name of the namespace.
  final pulumi.Input<String?>? namespaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SystemAssignedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'messaging':
          ?pulumi.Input.mapOptionalInputValue<Messaging, Map<String, dynamic>>(
            messaging,
            (value) => value.toMap(),
          ),
      'namespaceName': ?namespaceName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SystemAssignedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      messaging: pulumi.decodeOptionalObjectInput(
        map['messaging'],
        Messaging.fromMap,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
