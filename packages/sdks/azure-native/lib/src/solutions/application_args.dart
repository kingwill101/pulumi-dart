// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_jit_access_policy.dart';
import 'identity.dart';
import 'plan.dart';
import 'sku.dart';

/// {@template pulumi_solutions_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_solutions_application_args_doc}
class const ApplicationArgs({
  /// The fully qualified path of managed application definition Id.
  final pulumi.Input<String?>? applicationDefinitionId,

  /// The name of the managed application.
  final pulumi.Input<String?>? applicationName,

  /// The identity of the resource.
  final pulumi.Input<Identity?>? identity,

  /// The managed application Jit access policy.
  final pulumi.Input<ApplicationJitAccessPolicy?>? jitAccessPolicy,

  /// The kind of the managed application. Allowed values are MarketPlace and ServiceCatalog.
  required final pulumi.Input<String> kind,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// ID of the resource that manages this resource.
  final pulumi.Input<String?>? managedBy,

  /// The managed resource group Id.
  final pulumi.Input<String?>? managedResourceGroupId,

  /// Name and value pairs that define the managed application parameters. It can be a JObject or a well formed JSON string.
  final pulumi.Input<dynamic>? parameters,

  /// The plan information.
  final pulumi.Input<Plan?>? plan,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU of the resource.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationDefinitionId': ?applicationDefinitionId,
      'applicationName': ?applicationName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'jitAccessPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationJitAccessPolicy,
            Map<String, dynamic>
          >(jitAccessPolicy, (value) => value.toMap()),
      'kind': kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'managedResourceGroupId': ?managedResourceGroupId,
      'parameters': ?parameters,
      'plan': ?pulumi.Input.mapOptionalInputValue<Plan, Map<String, dynamic>>(
        plan,
        (value) => value.toMap(),
      ),
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationDefinitionId: pulumi.decodeOptionalInput(
        map['applicationDefinitionId'],
        pulumi.decodeString,
      ),
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      jitAccessPolicy: pulumi.decodeOptionalObjectInput(
        map['jitAccessPolicy'],
        ApplicationJitAccessPolicy.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      managedResourceGroupId: pulumi.decodeOptionalInput(
        map['managedResourceGroupId'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => value,
      ),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], Plan.fromMap),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
