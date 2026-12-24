// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_custom_output_configuration.dart';
import 'project_data_automation_library_configuration.dart';
import 'project_encryption_configuration.dart';
import 'project_override_configuration.dart';
import 'project_standard_output_configuration.dart';
import 'project_timeouts.dart';

/// Input properties used for looking up and filtering Project resources.
class const ProjectState({
  /// ARN of the project.
  final pulumi.Input<String?>? arn,

  /// Time the project was created, in RFC3339 format.
  final pulumi.Input<String?>? creationTime,

  /// Blueprints used for custom output. See `customOutputConfiguration` Block below.
  final pulumi.Input<ProjectCustomOutputConfiguration?>?
  customOutputConfiguration,

  /// Data automation libraries used by the project. See `dataAutomationLibraryConfiguration` Block below.
  final pulumi.Input<ProjectDataAutomationLibraryConfiguration?>?
  dataAutomationLibraryConfiguration,

  /// Description of the project.
  final pulumi.Input<String?>? description,

  /// Encryption settings for the project. See `encryptionConfiguration` Block below.
  final pulumi.Input<ProjectEncryptionConfiguration?>? encryptionConfiguration,

  /// Time the project was last modified, in RFC3339 format.
  final pulumi.Input<String?>? lastModifiedTime,

  /// Name of the project. Changing this value forces a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Processing overrides for each modality. See `overrideConfiguration` Block below.
  final pulumi.Input<ProjectOverrideConfiguration?>? overrideConfiguration,

  /// Stage of the project.
  final pulumi.Input<String?>? projectStage,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Standard output to extract for each modality. See `standardOutputConfiguration` Block below.
  final pulumi.Input<ProjectStandardOutputConfiguration?>?
  standardOutputConfiguration,

  /// Status of the project.
  final pulumi.Input<String?>? status,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ProjectTimeouts?>? timeouts,

  /// Type of API the project works with. Valid values: `ASYNC`, `SYNC`. Defaults to `ASYNC`. Changing this value forces a new resource.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'customOutputConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectCustomOutputConfiguration,
            Map<String, dynamic>
          >(customOutputConfiguration, (value) => value.toMap()),
      'dataAutomationLibraryConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectDataAutomationLibraryConfiguration,
            Map<String, dynamic>
          >(dataAutomationLibraryConfiguration, (value) => value.toMap()),
      'description': ?description,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'overrideConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfiguration,
            Map<String, dynamic>
          >(overrideConfiguration, (value) => value.toMap()),
      'projectStage': ?projectStage,
      'region': ?region,
      'standardOutputConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfiguration,
            Map<String, dynamic>
          >(standardOutputConfiguration, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      customOutputConfiguration: pulumi.decodeOptionalObjectInput(
        map['customOutputConfiguration'],
        ProjectCustomOutputConfiguration.fromMap,
      ),
      dataAutomationLibraryConfiguration: pulumi.decodeOptionalObjectInput(
        map['dataAutomationLibraryConfiguration'],
        ProjectDataAutomationLibraryConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        ProjectEncryptionConfiguration.fromMap,
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      overrideConfiguration: pulumi.decodeOptionalObjectInput(
        map['overrideConfiguration'],
        ProjectOverrideConfiguration.fromMap,
      ),
      projectStage: pulumi.decodeOptionalInput(
        map['projectStage'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      standardOutputConfiguration: pulumi.decodeOptionalObjectInput(
        map['standardOutputConfiguration'],
        ProjectStandardOutputConfiguration.fromMap,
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ProjectTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
