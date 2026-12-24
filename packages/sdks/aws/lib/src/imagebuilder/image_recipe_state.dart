// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_recipe_block_device_mapping.dart';
import 'image_recipe_component.dart';
import 'image_recipe_systems_manager_agent.dart';

/// Input properties used for looking up and filtering ImageRecipe resources.
class const ImageRecipeState({
  /// Tags that are applied to the AMI that Image Builder creates during the Build phase prior to image distribution. Maximum of 50 tags.
  final pulumi.Input<Map<String, String>?>? amiTags,

  /// ARN of the image recipe.
  final pulumi.Input<String?>? arn,

  /// Configuration block(s) with block device mappings for the image recipe. Detailed below.
  final pulumi.Input<List<ImageRecipeBlockDeviceMapping>?>? blockDeviceMappings,

  /// Ordered configuration block(s) with components for the image recipe. Detailed below.
  final pulumi.Input<List<ImageRecipeComponent>?>? components,

  /// Date the image recipe was created.
  final pulumi.Input<String?>? dateCreated,

  /// Description of the image recipe.
  final pulumi.Input<String?>? description,

  /// Name of the image recipe.
  final pulumi.Input<String?>? name,

  /// Owner of the image recipe.
  final pulumi.Input<String?>? owner,

  /// The image recipe uses this image as a base from which to build your customized image. The value can be the base image ARN, an AMI ID, or an SSM Parameter referencing the AMI. For an SSM Parameter, enter the prefix `ssm:`, followed by the parameter name or ARN.
  final pulumi.Input<String?>? parentImage,

  /// Platform of the image recipe.
  final pulumi.Input<String?>? platform,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for the Systems Manager Agent installed by default by Image Builder. Detailed below.
  final pulumi.Input<ImageRecipeSystemsManagerAgent?>? systemsManagerAgent,

  /// Key-value map of resource tags for the image recipe. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Base64 encoded user data. Use this to provide commands or a command script to run when you launch your build instance.
  final pulumi.Input<String?>? userDataBase64,

  /// The semantic version of the image recipe, which specifies the version in the following format, with numeric values in each position to indicate a specific version: major.minor.patch. For example: 1.0.0.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? version,

  /// The working directory to be used during build and test workflows.
  final pulumi.Input<String?>? workingDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiTags': ?amiTags,
      'arn': ?arn,
      'blockDeviceMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageRecipeBlockDeviceMapping>,
            List<Map<String, dynamic>>
          >(
            blockDeviceMappings,
            (value) =>
                pulumi.Input.encodeList<
                  ImageRecipeBlockDeviceMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'components':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageRecipeComponent>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  ImageRecipeComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dateCreated': ?dateCreated,
      'description': ?description,
      'name': ?name,
      'owner': ?owner,
      'parentImage': ?parentImage,
      'platform': ?platform,
      'region': ?region,
      'systemsManagerAgent':
          ?pulumi.Input.mapOptionalInputValue<
            ImageRecipeSystemsManagerAgent,
            Map<String, dynamic>
          >(systemsManagerAgent, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userDataBase64': ?userDataBase64,
      'version': ?version,
      'workingDirectory': ?workingDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiTags: pulumi.decodeOptionalInput(
        map['amiTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      blockDeviceMappings: pulumi.decodeOptionalInput(
        map['blockDeviceMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          ImageRecipeBlockDeviceMapping.fromMap,
        ),
      ),
      components: pulumi.decodeOptionalInput(
        map['components'],
        (value) => pulumi.decodeObjectList(value, ImageRecipeComponent.fromMap),
      ),
      dateCreated: pulumi.decodeOptionalInput(
        map['dateCreated'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      parentImage: pulumi.decodeOptionalInput(
        map['parentImage'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      systemsManagerAgent: pulumi.decodeOptionalObjectInput(
        map['systemsManagerAgent'],
        ImageRecipeSystemsManagerAgent.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userDataBase64: pulumi.decodeOptionalInput(
        map['userDataBase64'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      workingDirectory: pulumi.decodeOptionalInput(
        map['workingDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
