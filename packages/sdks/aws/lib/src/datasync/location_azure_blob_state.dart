// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_azure_blob_sas_configuration.dart';

/// Input properties used for looking up and filtering LocationAzureBlob resources.
class const LocationAzureBlobState({
  /// The access tier that you want your objects or files transferred into. Valid values: `HOT`, `COOL` and `ARCHIVE`. Default: `HOT`.
  final pulumi.Input<String?>? accessTier,

  /// A list of DataSync Agent ARNs with which this location will be associated.
  final pulumi.Input<List<String>?>? agentArns,

  /// ARN of the DataSync Location.
  final pulumi.Input<String?>? arn,

  /// The authentication method DataSync uses to access your Azure Blob Storage. Valid values: `SAS`.
  final pulumi.Input<String?>? authenticationType,

  /// The type of blob that you want your objects or files to be when transferring them into Azure Blob Storage. Valid values: `BLOCK`. Default: `BLOCK`.
  final pulumi.Input<String?>? blobType,

  /// The URL of the Azure Blob Storage container involved in your transfer.
  final pulumi.Input<String?>? containerUrl,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The SAS configuration that allows DataSync to access your Azure Blob Storage. See configuration below.
  final pulumi.Input<LocationAzureBlobSasConfiguration?>? sasConfiguration,

  /// Path segments if you want to limit your transfer to a virtual directory in the container.
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTier': ?accessTier,
      'agentArns': ?agentArns,
      'arn': ?arn,
      'authenticationType': ?authenticationType,
      'blobType': ?blobType,
      'containerUrl': ?containerUrl,
      'region': ?region,
      'sasConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LocationAzureBlobSasConfiguration,
            Map<String, dynamic>
          >(sasConfiguration, (value) => value.toMap()),
      'subdirectory': ?subdirectory,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTier: pulumi.decodeOptionalInput(
        map['accessTier'],
        pulumi.decodeString,
      ),
      agentArns: pulumi.decodeOptionalInput(
        map['agentArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      blobType: pulumi.decodeOptionalInput(
        map['blobType'],
        pulumi.decodeString,
      ),
      containerUrl: pulumi.decodeOptionalInput(
        map['containerUrl'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sasConfiguration: pulumi.decodeOptionalObjectInput(
        map['sasConfiguration'],
        LocationAzureBlobSasConfiguration.fromMap,
      ),
      subdirectory: pulumi.decodeOptionalInput(
        map['subdirectory'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
