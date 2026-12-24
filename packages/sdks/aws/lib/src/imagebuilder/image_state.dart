// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_image_scanning_configuration.dart';
import 'image_image_tests_configuration.dart';
import 'image_logging_configuration.dart';
import 'image_output_resource.dart';
import 'image_workflow.dart';

/// Input properties used for looking up and filtering Image resources.
class const ImageState({
  /// ARN of the image.
  final pulumi.Input<String?>? arn,

  /// ARN of the container recipe.
  final pulumi.Input<String?>? containerRecipeArn,

  /// Date the image was created.
  final pulumi.Input<String?>? dateCreated,

  /// ARN of the Image Builder Distribution Configuration.
  final pulumi.Input<String?>? distributionConfigurationArn,

  /// Whether additional information about the image being created is collected. Defaults to `true`.
  final pulumi.Input<bool?>? enhancedImageMetadataEnabled,

  /// ARN of the service-linked role to be used by Image Builder to [execute workflows](https://docs.aws.amazon.com/imagebuilder/latest/userguide/manage-image-workflows.html).
  final pulumi.Input<String?>? executionRole,

  /// ARN of the image recipe.
  final pulumi.Input<String?>? imageRecipeArn,

  /// Configuration block with image scanning configuration. Detailed below.
  final pulumi.Input<ImageImageScanningConfiguration?>?
  imageScanningConfiguration,

  /// Configuration block with image tests configuration. Detailed below.
  final pulumi.Input<ImageImageTestsConfiguration?>? imageTestsConfiguration,

  /// ARN of the Image Builder Infrastructure Configuration.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? infrastructureConfigurationArn,

  /// Configuration block with logging configuration. Detailed below.
  final pulumi.Input<ImageLoggingConfiguration?>? loggingConfiguration,

  /// Name of the AMI.
  final pulumi.Input<String?>? name,

  /// Operating System version of the image.
  final pulumi.Input<String?>? osVersion,

  /// List of objects with resources created by the image.
  final pulumi.Input<List<ImageOutputResource>?>? outputResources,

  /// Platform of the image.
  final pulumi.Input<String?>? platform,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags for the Image Builder Image. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Version of the image.
  final pulumi.Input<String?>? version,

  /// Configuration block with the workflow configuration. Detailed below.
  final pulumi.Input<List<ImageWorkflow>?>? workflows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'containerRecipeArn': ?containerRecipeArn,
      'dateCreated': ?dateCreated,
      'distributionConfigurationArn': ?distributionConfigurationArn,
      'enhancedImageMetadataEnabled': ?enhancedImageMetadataEnabled,
      'executionRole': ?executionRole,
      'imageRecipeArn': ?imageRecipeArn,
      'imageScanningConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ImageImageScanningConfiguration,
            Map<String, dynamic>
          >(imageScanningConfiguration, (value) => value.toMap()),
      'imageTestsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ImageImageTestsConfiguration,
            Map<String, dynamic>
          >(imageTestsConfiguration, (value) => value.toMap()),
      'infrastructureConfigurationArn': ?infrastructureConfigurationArn,
      'loggingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ImageLoggingConfiguration,
            Map<String, dynamic>
          >(loggingConfiguration, (value) => value.toMap()),
      'name': ?name,
      'osVersion': ?osVersion,
      'outputResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageOutputResource>,
            List<Map<String, dynamic>>
          >(
            outputResources,
            (value) =>
                pulumi.Input.encodeList<
                  ImageOutputResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platform': ?platform,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'version': ?version,
      'workflows':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageWorkflow>,
            List<Map<String, dynamic>>
          >(
            workflows,
            (value) =>
                pulumi.Input.encodeList<ImageWorkflow, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      containerRecipeArn: pulumi.decodeOptionalInput(
        map['containerRecipeArn'],
        pulumi.decodeString,
      ),
      dateCreated: pulumi.decodeOptionalInput(
        map['dateCreated'],
        pulumi.decodeString,
      ),
      distributionConfigurationArn: pulumi.decodeOptionalInput(
        map['distributionConfigurationArn'],
        pulumi.decodeString,
      ),
      enhancedImageMetadataEnabled: pulumi.decodeOptionalInput(
        map['enhancedImageMetadataEnabled'],
        pulumi.decodeBool,
      ),
      executionRole: pulumi.decodeOptionalInput(
        map['executionRole'],
        pulumi.decodeString,
      ),
      imageRecipeArn: pulumi.decodeOptionalInput(
        map['imageRecipeArn'],
        pulumi.decodeString,
      ),
      imageScanningConfiguration: pulumi.decodeOptionalObjectInput(
        map['imageScanningConfiguration'],
        ImageImageScanningConfiguration.fromMap,
      ),
      imageTestsConfiguration: pulumi.decodeOptionalObjectInput(
        map['imageTestsConfiguration'],
        ImageImageTestsConfiguration.fromMap,
      ),
      infrastructureConfigurationArn: pulumi.decodeOptionalInput(
        map['infrastructureConfigurationArn'],
        pulumi.decodeString,
      ),
      loggingConfiguration: pulumi.decodeOptionalObjectInput(
        map['loggingConfiguration'],
        ImageLoggingConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osVersion: pulumi.decodeOptionalInput(
        map['osVersion'],
        pulumi.decodeString,
      ),
      outputResources: pulumi.decodeOptionalInput(
        map['outputResources'],
        (value) => pulumi.decodeObjectList(value, ImageOutputResource.fromMap),
      ),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      workflows: pulumi.decodeOptionalInput(
        map['workflows'],
        (value) => pulumi.decodeObjectList(value, ImageWorkflow.fromMap),
      ),
    );
  }
}
