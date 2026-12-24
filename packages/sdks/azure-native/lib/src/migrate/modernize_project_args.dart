// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'modernize_project_model_properties.dart';
import 'resource_identity.dart';

/// {@template pulumi_migrate_modernize_project_args_doc}
/// The set of arguments for ModernizeProject.
/// {@endtemplate}
/// {@macro pulumi_migrate_modernize_project_args_doc}
class const ModernizeProjectArgs({
  final pulumi.Input<ResourceIdentity?>? identity,

  /// Gets or sets the location of the modernizeProject.
  final pulumi.Input<String?>? location,

  /// ModernizeProject Name.
  final pulumi.Input<String?>? modernizeProjectName,

  /// ModernizeProject properties.
  final pulumi.Input<ModernizeProjectModelProperties?>? properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Subscription Id in which project was created.
  final pulumi.Input<String?>? subscriptionId,

  /// Gets or sets the resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'modernizeProjectName': ?modernizeProjectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ModernizeProjectModelProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ResourceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      modernizeProjectName: pulumi.decodeOptionalInput(
        map['modernizeProjectName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ModernizeProjectModelProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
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
