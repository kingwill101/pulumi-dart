// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_pipeline_image_scanning_configuration.dart';
import 'image_pipeline_image_tests_configuration.dart';
import 'image_pipeline_logging_configuration.dart';
import 'image_pipeline_schedule.dart';
import 'image_pipeline_workflow.dart';

/// Input properties used for looking up and filtering ImagePipeline resources.
class const ImagePipelineState({
  /// ARN of the image pipeline.
  final pulumi.Input<String?>? arn,

  /// ARN of the container recipe.
  final pulumi.Input<String?>? containerRecipeArn,

  /// Date the image pipeline was created.
  final pulumi.Input<String?>? dateCreated,

  /// Date the image pipeline was last run.
  final pulumi.Input<String?>? dateLastRun,

  /// Date the image pipeline will run next.
  final pulumi.Input<String?>? dateNextRun,

  /// Date the image pipeline was updated.
  final pulumi.Input<String?>? dateUpdated,

  /// Description of the image pipeline.
  final pulumi.Input<String?>? description,

  /// ARN of the Image Builder Distribution Configuration.
  final pulumi.Input<String?>? distributionConfigurationArn,

  /// Whether additional information about the image being created is collected. Defaults to `true`.
  final pulumi.Input<bool?>? enhancedImageMetadataEnabled,

  /// ARN of the service-linked role to be used by Image Builder to [execute workflows](https://docs.aws.amazon.com/imagebuilder/latest/userguide/manage-image-workflows.html).
  final pulumi.Input<String?>? executionRole,

  /// ARN of the image recipe.
  final pulumi.Input<String?>? imageRecipeArn,

  /// Configuration block with image scanning configuration. Detailed below.
  final pulumi.Input<ImagePipelineImageScanningConfiguration?>?
  imageScanningConfiguration,

  /// Configuration block with image tests configuration. Detailed below.
  final pulumi.Input<ImagePipelineImageTestsConfiguration?>?
  imageTestsConfiguration,

  /// ARN of the Image Builder Infrastructure Configuration.
  final pulumi.Input<String?>? infrastructureConfigurationArn,

  /// Configuration block with logging configuration. Detailed below.
  final pulumi.Input<ImagePipelineLoggingConfiguration?>? loggingConfiguration,

  /// Name of the image pipeline.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Platform of the image pipeline.
  final pulumi.Input<String?>? platform,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block with schedule settings. Detailed below.
  final pulumi.Input<ImagePipelineSchedule?>? schedule,

  /// Status of the image pipeline. Valid values are `DISABLED` and `ENABLED`. Defaults to `ENABLED`.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags for the image pipeline. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block with the workflow configuration. Detailed below.
  final pulumi.Input<List<ImagePipelineWorkflow>?>? workflows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'containerRecipeArn': ?containerRecipeArn,
      'dateCreated': ?dateCreated,
      'dateLastRun': ?dateLastRun,
      'dateNextRun': ?dateNextRun,
      'dateUpdated': ?dateUpdated,
      'description': ?description,
      'distributionConfigurationArn': ?distributionConfigurationArn,
      'enhancedImageMetadataEnabled': ?enhancedImageMetadataEnabled,
      'executionRole': ?executionRole,
      'imageRecipeArn': ?imageRecipeArn,
      'imageScanningConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ImagePipelineImageScanningConfiguration,
            Map<String, dynamic>
          >(imageScanningConfiguration, (value) => value.toMap()),
      'imageTestsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ImagePipelineImageTestsConfiguration,
            Map<String, dynamic>
          >(imageTestsConfiguration, (value) => value.toMap()),
      'infrastructureConfigurationArn': ?infrastructureConfigurationArn,
      'loggingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ImagePipelineLoggingConfiguration,
            Map<String, dynamic>
          >(loggingConfiguration, (value) => value.toMap()),
      'name': ?name,
      'platform': ?platform,
      'region': ?region,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            ImagePipelineSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'workflows':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImagePipelineWorkflow>,
            List<Map<String, dynamic>>
          >(
            workflows,
            (value) =>
                pulumi.Input.encodeList<
                  ImagePipelineWorkflow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
      dateLastRun: pulumi.decodeOptionalInput(
        map['dateLastRun'],
        pulumi.decodeString,
      ),
      dateNextRun: pulumi.decodeOptionalInput(
        map['dateNextRun'],
        pulumi.decodeString,
      ),
      dateUpdated: pulumi.decodeOptionalInput(
        map['dateUpdated'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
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
        ImagePipelineImageScanningConfiguration.fromMap,
      ),
      imageTestsConfiguration: pulumi.decodeOptionalObjectInput(
        map['imageTestsConfiguration'],
        ImagePipelineImageTestsConfiguration.fromMap,
      ),
      infrastructureConfigurationArn: pulumi.decodeOptionalInput(
        map['infrastructureConfigurationArn'],
        pulumi.decodeString,
      ),
      loggingConfiguration: pulumi.decodeOptionalObjectInput(
        map['loggingConfiguration'],
        ImagePipelineLoggingConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        ImagePipelineSchedule.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workflows: pulumi.decodeOptionalInput(
        map['workflows'],
        (value) =>
            pulumi.decodeObjectList(value, ImagePipelineWorkflow.fromMap),
      ),
    );
  }
}
