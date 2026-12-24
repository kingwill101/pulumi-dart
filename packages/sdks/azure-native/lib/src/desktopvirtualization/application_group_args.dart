// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_model_with_allowed_property_set_identity.dart';
import 'resource_model_with_allowed_property_set_plan.dart';
import 'resource_model_with_allowed_property_set_sku.dart';

/// {@template pulumi_desktopvirtualization_application_group_args_doc}
/// The set of arguments for ApplicationGroup.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_application_group_args_doc}
class const ApplicationGroupArgs({
  /// The name of the application group
  final pulumi.Input<String?>? applicationGroupName,

  /// Resource Type of ApplicationGroup.
  required final pulumi.Input<dynamic> applicationGroupType,

  /// Description of ApplicationGroup.
  final pulumi.Input<String?>? description,

  /// Friendly name of ApplicationGroup.
  final pulumi.Input<String?>? friendlyName,

  /// HostPool arm path of ApplicationGroup.
  required final pulumi.Input<String> hostPoolArmPath,
  final pulumi.Input<ResourceModelWithAllowedPropertySetIdentity?>? identity,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type. E.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  final pulumi.Input<String?>? managedBy,
  final pulumi.Input<ResourceModelWithAllowedPropertySetPlan?>? plan,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Boolean representing whether the applicationGroup is show in the feed.
  final pulumi.Input<bool?>? showInFeed,
  final pulumi.Input<ResourceModelWithAllowedPropertySetSku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGroupName': ?applicationGroupName,
      'applicationGroupType': applicationGroupType,
      'description': ?description,
      'friendlyName': ?friendlyName,
      'hostPoolArmPath': hostPoolArmPath,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceModelWithAllowedPropertySetIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceModelWithAllowedPropertySetPlan,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'showInFeed': ?showInFeed,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceModelWithAllowedPropertySetSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGroupName: pulumi.decodeOptionalInput(
        map['applicationGroupName'],
        pulumi.decodeString,
      ),
      applicationGroupType: pulumi.decodeInput(
        map['applicationGroupType'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostPoolArmPath: pulumi.decodeInput(
        map['hostPoolArmPath'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ResourceModelWithAllowedPropertySetIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeOptionalObjectInput(
        map['plan'],
        ResourceModelWithAllowedPropertySetPlan.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      showInFeed: pulumi.decodeOptionalInput(
        map['showInFeed'],
        pulumi.decodeBool,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        ResourceModelWithAllowedPropertySetSku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
