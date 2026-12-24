// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_project_schema_conversion_application_attributes.dart';
import 'migration_project_source_data_provider_descriptor.dart';
import 'migration_project_target_data_provider_descriptor.dart';
import 'migration_project_timeouts.dart';

/// Input properties used for looking up and filtering MigrationProject resources.
class const MigrationProjectState({
  /// ARN of the migration project.
  final pulumi.Input<String?>? arn,

  /// Time the migration project was created, in RFC3339 format.
  final pulumi.Input<String?>? creationTime,

  /// User-friendly description of the migration project.
  final pulumi.Input<String?>? description,

  /// ARN of the instance profile associated with the migration project.
  final pulumi.Input<String?>? instanceProfileArn,

  /// Name of the associated instance profile.
  final pulumi.Input<String?>? instanceProfileName,

  /// User-friendly name for the migration project.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Schema conversion application attributes, including the S3 bucket path and S3 role ARN. See `schemaConversionApplicationAttributes` Block below.
  final pulumi.Input<MigrationProjectSchemaConversionApplicationAttributes?>?
  schemaConversionApplicationAttributes,

  /// Information about the source data provider. See `sourceDataProviderDescriptor` Block below.
  final pulumi.Input<List<MigrationProjectSourceDataProviderDescriptor>?>?
  sourceDataProviderDescriptors,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Information about the target data provider. See `targetDataProviderDescriptor` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<MigrationProjectTargetDataProviderDescriptor>?>?
  targetDataProviderDescriptors,
  final pulumi.Input<MigrationProjectTimeouts?>? timeouts,

  /// JSON string that specifies the transformation rules for the migration project. Homogeneous data migrations do not support transformation rules.
  final pulumi.Input<String?>? transformationRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'description': ?description,
      'instanceProfileArn': ?instanceProfileArn,
      'instanceProfileName': ?instanceProfileName,
      'name': ?name,
      'region': ?region,
      'schemaConversionApplicationAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationProjectSchemaConversionApplicationAttributes,
            Map<String, dynamic>
          >(schemaConversionApplicationAttributes, (value) => value.toMap()),
      'sourceDataProviderDescriptors':
          ?pulumi.Input.mapOptionalInputValue<
            List<MigrationProjectSourceDataProviderDescriptor>,
            List<Map<String, dynamic>>
          >(
            sourceDataProviderDescriptors,
            (value) =>
                pulumi.Input.encodeList<
                  MigrationProjectSourceDataProviderDescriptor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetDataProviderDescriptors':
          ?pulumi.Input.mapOptionalInputValue<
            List<MigrationProjectTargetDataProviderDescriptor>,
            List<Map<String, dynamic>>
          >(
            targetDataProviderDescriptors,
            (value) =>
                pulumi.Input.encodeList<
                  MigrationProjectTargetDataProviderDescriptor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationProjectTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'transformationRules': ?transformationRules,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceProfileArn: pulumi.decodeOptionalInput(
        map['instanceProfileArn'],
        pulumi.decodeString,
      ),
      instanceProfileName: pulumi.decodeOptionalInput(
        map['instanceProfileName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schemaConversionApplicationAttributes: pulumi.decodeOptionalObjectInput(
        map['schemaConversionApplicationAttributes'],
        MigrationProjectSchemaConversionApplicationAttributes.fromMap,
      ),
      sourceDataProviderDescriptors: pulumi.decodeOptionalInput(
        map['sourceDataProviderDescriptors'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrationProjectSourceDataProviderDescriptor.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetDataProviderDescriptors: pulumi.decodeOptionalInput(
        map['targetDataProviderDescriptors'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrationProjectTargetDataProviderDescriptor.fromMap,
        ),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MigrationProjectTimeouts.fromMap,
      ),
      transformationRules: pulumi.decodeOptionalInput(
        map['transformationRules'],
        pulumi.decodeString,
      ),
    );
  }
}
