// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_custom_output_configuration.dart';
import 'project_data_automation_library_configuration.dart';
import 'project_encryption_configuration.dart';
import 'project_override_configuration.dart';
import 'project_standard_output_configuration.dart';
import 'project_timeouts.dart';

/// {@template pulumi_bedrockdataautomation_project_project_args_doc}
/// The set of arguments for Project.
/// {@endtemplate}
/// {@macro pulumi_bedrockdataautomation_project_project_args_doc}
class const ProjectArgs({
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

  /// Name of the project. Changing this value forces a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Processing overrides for each modality. See `overrideConfiguration` Block below.
  final pulumi.Input<ProjectOverrideConfiguration?>? overrideConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Standard output to extract for each modality. See `standardOutputConfiguration` Block below.
  final pulumi.Input<ProjectStandardOutputConfiguration?>?
  standardOutputConfiguration,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ProjectTimeouts?>? timeouts,

  /// Type of API the project works with. Valid values: `ASYNC`, `SYNC`. Defaults to `ASYNC`. Changing this value forces a new resource.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'name': ?name,
      'overrideConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfiguration,
            Map<String, dynamic>
          >(overrideConfiguration, (value) => value.toMap()),
      'region': ?region,
      'standardOutputConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfiguration,
            Map<String, dynamic>
          >(standardOutputConfiguration, (value) => value.toMap()),
      'tags': ?tags,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      overrideConfiguration: pulumi.decodeOptionalObjectInput(
        map['overrideConfiguration'],
        ProjectOverrideConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      standardOutputConfiguration: pulumi.decodeOptionalObjectInput(
        map['standardOutputConfiguration'],
        ProjectStandardOutputConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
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
