// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_pipeline_image_scanning_configuration.dart';
import 'get_image_pipeline_image_tests_configuration.dart';
import 'get_image_pipeline_schedule.dart';

/// Result data returned by getImagePipeline.
class const GetImagePipelineResult({
  final String? arn,

  /// ARN of the container recipe.
  final String? containerRecipeArn,

  /// Date the image pipeline was created.
  final String? dateCreated,

  /// Date the image pipeline was last run.
  final String? dateLastRun,

  /// Date the image pipeline will run next.
  final String? dateNextRun,

  /// Date the image pipeline was updated.
  final String? dateUpdated,

  /// Description of the image pipeline.
  final String? description,

  /// ARN of the Image Builder Distribution Configuration.
  final String? distributionConfigurationArn,

  /// Whether additional information about the image being created is collected.
  final bool? enhancedImageMetadataEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN of the image recipe.
  final String? imageRecipeArn,
  final List<GetImagePipelineImageScanningConfiguration>?
  imageScanningConfigurations,

  /// List of an object with image tests configuration.
  final List<GetImagePipelineImageTestsConfiguration>? imageTestsConfigurations,

  /// ARN of the Image Builder Infrastructure Configuration.
  final String? infrastructureConfigurationArn,

  /// Name of the image pipeline.
  final String? name,

  /// Platform of the image pipeline.
  final String? platform,
  final String? region,

  /// List of an object with schedule settings.
  final List<GetImagePipelineSchedule>? schedules,

  /// Status of the image pipeline.
  final String? status,

  /// Key-value map of resource tags for the image pipeline.
  final Map<String, String>? tags,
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
      'id': ?id,
      'imageRecipeArn': ?imageRecipeArn,
      'imageScanningConfigurations': ?switch (imageScanningConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImagePipelineImageScanningConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'imageTestsConfigurations': ?switch (imageTestsConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImagePipelineImageTestsConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'infrastructureConfigurationArn': ?infrastructureConfigurationArn,
      'name': ?name,
      'platform': ?platform,
      'region': ?region,
      'schedules': ?switch (schedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImagePipelineSchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      containerRecipeArn: pulumi.decodeOptional(
        map['containerRecipeArn'],
        pulumi.decodeString,
      ),
      dateCreated: pulumi.decodeOptional(
        map['dateCreated'],
        pulumi.decodeString,
      ),
      dateLastRun: pulumi.decodeOptional(
        map['dateLastRun'],
        pulumi.decodeString,
      ),
      dateNextRun: pulumi.decodeOptional(
        map['dateNextRun'],
        pulumi.decodeString,
      ),
      dateUpdated: pulumi.decodeOptional(
        map['dateUpdated'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      distributionConfigurationArn: pulumi.decodeOptional(
        map['distributionConfigurationArn'],
        pulumi.decodeString,
      ),
      enhancedImageMetadataEnabled: pulumi.decodeOptional(
        map['enhancedImageMetadataEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageRecipeArn: pulumi.decodeOptional(
        map['imageRecipeArn'],
        pulumi.decodeString,
      ),
      imageScanningConfigurations: pulumi.decodeOptional(
        map['imageScanningConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImagePipelineImageScanningConfiguration.fromMap,
        ),
      ),
      imageTestsConfigurations: pulumi.decodeOptional(
        map['imageTestsConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImagePipelineImageTestsConfiguration.fromMap,
        ),
      ),
      infrastructureConfigurationArn: pulumi.decodeOptional(
        map['infrastructureConfigurationArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platform: pulumi.decodeOptional(map['platform'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      schedules: pulumi.decodeOptional(
        map['schedules'],
        (value) =>
            pulumi.decodeObjectList(value, GetImagePipelineSchedule.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
