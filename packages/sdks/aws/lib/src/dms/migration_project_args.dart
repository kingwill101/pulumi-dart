// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_project_schema_conversion_application_attributes.dart';
import 'migration_project_source_data_provider_descriptor.dart';
import 'migration_project_target_data_provider_descriptor.dart';
import 'migration_project_timeouts.dart';

/// {@template pulumi_dms_migration_project_migration_project_args_doc}
/// The set of arguments for MigrationProject.
/// {@endtemplate}
/// {@macro pulumi_dms_migration_project_migration_project_args_doc}
class const MigrationProjectArgs({
  /// User-friendly description of the migration project.
  final pulumi.Input<String?>? description,

  /// ARN of the instance profile associated with the migration project.
  required final pulumi.Input<String> instanceProfileArn,

  /// User-friendly name for the migration project.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Schema conversion application attributes, including the S3 bucket path and S3 role ARN. See `schemaConversionApplicationAttributes` Block below.
  final pulumi.Input<MigrationProjectSchemaConversionApplicationAttributes?>?
  schemaConversionApplicationAttributes,

  /// Information about the source data provider. See `sourceDataProviderDescriptor` Block below.
  required final pulumi.Input<
    List<MigrationProjectSourceDataProviderDescriptor>
  >
  sourceDataProviderDescriptors,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Information about the target data provider. See `targetDataProviderDescriptor` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<
    List<MigrationProjectTargetDataProviderDescriptor>
  >
  targetDataProviderDescriptors,
  final pulumi.Input<MigrationProjectTimeouts?>? timeouts,

  /// JSON string that specifies the transformation rules for the migration project. Homogeneous data migrations do not support transformation rules.
  final pulumi.Input<String?>? transformationRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'instanceProfileArn': instanceProfileArn,
      'name': ?name,
      'region': ?region,
      'schemaConversionApplicationAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationProjectSchemaConversionApplicationAttributes,
            Map<String, dynamic>
          >(schemaConversionApplicationAttributes, (value) => value.toMap()),
      'sourceDataProviderDescriptors':
          pulumi.Input.mapInputValue<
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
      'targetDataProviderDescriptors':
          pulumi.Input.mapInputValue<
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceProfileArn: pulumi.decodeInput(
        map['instanceProfileArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schemaConversionApplicationAttributes: pulumi.decodeOptionalObjectInput(
        map['schemaConversionApplicationAttributes'],
        MigrationProjectSchemaConversionApplicationAttributes.fromMap,
      ),
      sourceDataProviderDescriptors: pulumi.decodeInput(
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
      targetDataProviderDescriptors: pulumi.decodeInput(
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
