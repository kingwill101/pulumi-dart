// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_image_scanning_configuration.dart';
import 'get_image_image_tests_configuration.dart';
import 'get_image_output_resource.dart';

/// Result data returned by getImage.
class const GetImageResult({
  final String? arn,

  /// Build version ARN of the image. This will always have the `#.#.#/#` suffix.
  final String? buildVersionArn,

  /// ARN of the container recipe.
  final String? containerRecipeArn,

  /// Date the image was created.
  final String? dateCreated,

  /// ARN of the Image Builder Distribution Configuration.
  final String? distributionConfigurationArn,

  /// Whether additional information about the image being created is collected.
  final bool? enhancedImageMetadataEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN of the image recipe.
  final String? imageRecipeArn,

  /// List of an object with image scanning configuration fields.
  final List<GetImageImageScanningConfiguration>? imageScanningConfigurations,

  /// List of an object with image tests configuration.
  final List<GetImageImageTestsConfiguration>? imageTestsConfigurations,

  /// ARN of the Image Builder Infrastructure Configuration.
  final String? infrastructureConfigurationArn,

  /// Name of the AMI.
  final String? name,

  /// Operating System version of the image.
  final String? osVersion,

  /// List of objects with resources created by the image.
  final List<GetImageOutputResource>? outputResources,

  /// Platform of the image.
  final String? platform,

  /// Region of the container image.
  final String? region,

  /// Key-value map of resource tags for the image.
  final Map<String, String>? tags,

  /// Version of the image.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'buildVersionArn': ?buildVersionArn,
      'containerRecipeArn': ?containerRecipeArn,
      'dateCreated': ?dateCreated,
      'distributionConfigurationArn': ?distributionConfigurationArn,
      'enhancedImageMetadataEnabled': ?enhancedImageMetadataEnabled,
      'id': ?id,
      'imageRecipeArn': ?imageRecipeArn,
      'imageScanningConfigurations': ?switch (imageScanningConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImageImageScanningConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'imageTestsConfigurations': ?switch (imageTestsConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetImageImageTestsConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'infrastructureConfigurationArn': ?infrastructureConfigurationArn,
      'name': ?name,
      'osVersion': ?osVersion,
      'outputResources': ?switch (outputResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImageOutputResource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'platform': ?platform,
      'region': ?region,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      buildVersionArn: pulumi.decodeOptional(
        map['buildVersionArn'],
        pulumi.decodeString,
      ),
      containerRecipeArn: pulumi.decodeOptional(
        map['containerRecipeArn'],
        pulumi.decodeString,
      ),
      dateCreated: pulumi.decodeOptional(
        map['dateCreated'],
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
          GetImageImageScanningConfiguration.fromMap,
        ),
      ),
      imageTestsConfigurations: pulumi.decodeOptional(
        map['imageTestsConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImageImageTestsConfiguration.fromMap,
        ),
      ),
      infrastructureConfigurationArn: pulumi.decodeOptional(
        map['infrastructureConfigurationArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osVersion: pulumi.decodeOptional(map['osVersion'], pulumi.decodeString),
      outputResources: pulumi.decodeOptional(
        map['outputResources'],
        (value) =>
            pulumi.decodeObjectList(value, GetImageOutputResource.fromMap),
      ),
      platform: pulumi.decodeOptional(map['platform'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
