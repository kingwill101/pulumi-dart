// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_image_scanning_configuration.dart';
import 'image_image_tests_configuration.dart';
import 'image_logging_configuration.dart';
import 'image_workflow.dart';

/// {@template pulumi_imagebuilder_image_image_args_doc}
/// The set of arguments for Image.
/// {@endtemplate}
/// {@macro pulumi_imagebuilder_image_image_args_doc}
class const ImageArgs({
  /// ARN of the container recipe.
  final pulumi.Input<String?>? containerRecipeArn,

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
  required final pulumi.Input<String> infrastructureConfigurationArn,

  /// Configuration block with logging configuration. Detailed below.
  final pulumi.Input<ImageLoggingConfiguration?>? loggingConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags for the Image Builder Image. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration block with the workflow configuration. Detailed below.
  final pulumi.Input<List<ImageWorkflow>?>? workflows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRecipeArn': ?containerRecipeArn,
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
      'infrastructureConfigurationArn': infrastructureConfigurationArn,
      'loggingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ImageLoggingConfiguration,
            Map<String, dynamic>
          >(loggingConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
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
      containerRecipeArn: pulumi.decodeOptionalInput(
        map['containerRecipeArn'],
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
      infrastructureConfigurationArn: pulumi.decodeInput(
        map['infrastructureConfigurationArn'],
        pulumi.decodeString,
      ),
      loggingConfiguration: pulumi.decodeOptionalObjectInput(
        map['loggingConfiguration'],
        ImageLoggingConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workflows: pulumi.decodeOptionalInput(
        map['workflows'],
        (value) => pulumi.decodeObjectList(value, ImageWorkflow.fromMap),
      ),
    );
  }
}
