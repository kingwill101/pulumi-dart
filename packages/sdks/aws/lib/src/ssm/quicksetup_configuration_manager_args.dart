// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'quicksetup_configuration_manager_configuration_definition.dart';
import 'quicksetup_configuration_manager_timeouts.dart';

/// {@template pulumi_ssm_quicksetup_configuration_manager_quicksetup_configuration_manager_args_doc}
/// The set of arguments for QuicksetupConfigurationManager.
/// {@endtemplate}
/// {@macro pulumi_ssm_quicksetup_configuration_manager_quicksetup_configuration_manager_args_doc}
class const QuicksetupConfigurationManagerArgs({
  /// Definition of the Quick Setup configuration that the configuration manager deploys. See `configurationDefinition` below.
  required final pulumi.Input<
    QuicksetupConfigurationManagerConfigurationDefinition
  >
  configurationDefinition,

  /// Description of the configuration manager.
  final pulumi.Input<String?>? description,

  /// Configuration manager name.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<QuicksetupConfigurationManagerTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationDefinition':
          pulumi.Input.mapInputValue<
            QuicksetupConfigurationManagerConfigurationDefinition,
            Map<String, dynamic>
          >(configurationDefinition, (value) => value.toMap()),
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            QuicksetupConfigurationManagerTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationDefinition: pulumi.decodeObjectInput(
        map['configurationDefinition'],
        QuicksetupConfigurationManagerConfigurationDefinition.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        QuicksetupConfigurationManagerTimeouts.fromMap,
      ),
    );
  }
}
