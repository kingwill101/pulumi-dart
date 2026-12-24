// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'saas_creation_properties.dart';

/// {@template pulumi_saas_saas_subscription_level_args_doc}
/// The set of arguments for SaasSubscriptionLevel.
/// {@endtemplate}
/// {@macro pulumi_saas_saas_subscription_level_args_doc}
class const SaasSubscriptionLevelArgs({
  /// Resource location. Only value allowed for SaaS is 'global'
  final pulumi.Input<String?>? location,

  /// The resource name
  final pulumi.Input<String?>? name,

  /// Properties of the SaaS resource that are relevant for creation.
  final pulumi.Input<SaasCreationProperties?>? properties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource.
  final pulumi.Input<String?>? resourceName,

  /// the resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SaasCreationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SaasCreationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
