// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_bulk_instances_operation_properties.dart';
import 'managed_service_identity.dart';
import 'plan.dart';

/// {@template pulumi_computebulkactions_bulk_action_args_doc}
/// The set of arguments for BulkAction.
/// {@endtemplate}
/// {@macro pulumi_computebulkactions_bulk_action_args_doc}
class const BulkActionArgs({
  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The location name.
  required final pulumi.Input<String> location,

  /// The name of the LaunchBulkInstancesOperation.
  final pulumi.Input<String?>? name,

  /// Details of the resource plan.
  final pulumi.Input<Plan?>? plan,

  /// The resource-specific properties for this resource.
  final pulumi.Input<LaunchBulkInstancesOperationProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Zones in which the LaunchBulkInstancesOperation is available
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': location,
      'name': ?name,
      'plan': ?pulumi.Input.mapOptionalInputValue<Plan, Map<String, dynamic>>(
        plan,
        (value) => value.toMap(),
      ),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchBulkInstancesOperationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], Plan.fromMap),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        LaunchBulkInstancesOperationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
