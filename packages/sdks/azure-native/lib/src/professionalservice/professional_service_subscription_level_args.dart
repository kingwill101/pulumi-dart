// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'professional_service_creation_properties.dart';

/// {@template pulumi_professionalservice_professional_service_subscription_level_args_doc}
/// The set of arguments for ProfessionalServiceSubscriptionLevel.
/// {@endtemplate}
/// {@macro pulumi_professionalservice_professional_service_subscription_level_args_doc}
class const ProfessionalServiceSubscriptionLevelArgs({
  /// Resource location. Only value allowed for ProfessionalService is 'global'
  final pulumi.Input<String?>? location,

  /// The resource name
  final pulumi.Input<String?>? name,

  /// Properties of the ProfessionalService resource that are relevant for creation.
  final pulumi.Input<ProfessionalServiceCreationProperties?>? properties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource.
  final pulumi.Input<String?>? resourceName,

  /// The Azure subscription ID. This is a GUID-formatted string (e.g. 00000000-0000-0000-0000-000000000000)
  final pulumi.Input<String?>? subscriptionId,

  /// the resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ProfessionalServiceCreationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'subscriptionId': ?subscriptionId,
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
        ProfessionalServiceCreationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
