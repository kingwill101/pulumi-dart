// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_recipe_block_device_mapping.dart';
import 'get_image_recipe_component.dart';

/// Result data returned by getImageRecipe.
class const GetImageRecipeResult({
  /// Tags that are applied to the AMI that Image Builder creates during the Build phase prior to image distribution.
  final Map<String, String>? amiTags,
  final String? arn,

  /// Set of objects with block device mappings for the image recipe.
  final List<GetImageRecipeBlockDeviceMapping>? blockDeviceMappings,

  /// List of objects with components for the image recipe.
  final List<GetImageRecipeComponent>? components,

  /// Date the image recipe was created.
  final String? dateCreated,

  /// Description of the image recipe.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the image recipe.
  final String? name,

  /// Owner of the image recipe.
  final String? owner,

  /// Base image of the image recipe.
  final String? parentImage,

  /// Platform of the image recipe.
  final String? platform,
  final String? region,

  /// Key-value map of resource tags for the image recipe.
  final Map<String, String>? tags,

  /// Base64 encoded contents of user data. Commands or a command script to run when build instance is launched.
  final String? userDataBase64,

  /// Version of the image recipe.
  final String? version,

  /// Working directory used during build and test workflows.
  final String? workingDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiTags': ?amiTags,
      'arn': ?arn,
      'blockDeviceMappings': ?switch (blockDeviceMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImageRecipeBlockDeviceMapping,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'components': ?switch (components) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImageRecipeComponent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dateCreated': ?dateCreated,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'owner': ?owner,
      'parentImage': ?parentImage,
      'platform': ?platform,
      'region': ?region,
      'tags': ?tags,
      'userDataBase64': ?userDataBase64,
      'version': ?version,
      'workingDirectory': ?workingDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiTags: pulumi.decodeOptional(
        map['amiTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      blockDeviceMappings: pulumi.decodeOptional(
        map['blockDeviceMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImageRecipeBlockDeviceMapping.fromMap,
        ),
      ),
      components: pulumi.decodeOptional(
        map['components'],
        (value) =>
            pulumi.decodeObjectList(value, GetImageRecipeComponent.fromMap),
      ),
      dateCreated: pulumi.decodeOptional(
        map['dateCreated'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      parentImage: pulumi.decodeOptional(
        map['parentImage'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeOptional(map['platform'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userDataBase64: pulumi.decodeOptional(
        map['userDataBase64'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      workingDirectory: pulumi.decodeOptional(
        map['workingDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
