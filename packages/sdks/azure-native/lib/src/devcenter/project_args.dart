// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'project_catalog_settings.dart';

/// {@template pulumi_devcenter_project_args_doc}
/// The set of arguments for Project.
/// {@endtemplate}
/// {@macro pulumi_devcenter_project_args_doc}
class const ProjectArgs({
  /// Settings to be used when associating a project with a catalog.
  final pulumi.Input<ProjectCatalogSettings?>? catalogSettings,

  /// Description of the project.
  final pulumi.Input<String?>? description,

  /// Resource Id of an associated DevCenter
  final pulumi.Input<String?>? devCenterId,

  /// The display name of the project.
  final pulumi.Input<String?>? displayName,

  /// Managed identity properties
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// When specified, limits the maximum number of Dev Boxes a single user can create across all pools in the project. This will have no effect on existing Dev Boxes when reduced.
  final pulumi.Input<int?>? maxDevBoxesPerUser,

  /// The name of the project.
  final pulumi.Input<String?>? projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectCatalogSettings,
            Map<String, dynamic>
          >(catalogSettings, (value) => value.toMap()),
      'description': ?description,
      'devCenterId': ?devCenterId,
      'displayName': ?displayName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'maxDevBoxesPerUser': ?maxDevBoxesPerUser,
      'projectName': ?projectName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogSettings: pulumi.decodeOptionalObjectInput(
        map['catalogSettings'],
        ProjectCatalogSettings.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      devCenterId: pulumi.decodeOptionalInput(
        map['devCenterId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxDevBoxesPerUser: pulumi.decodeOptionalInput(
        map['maxDevBoxesPerUser'],
        pulumi.decodeInt,
      ),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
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
