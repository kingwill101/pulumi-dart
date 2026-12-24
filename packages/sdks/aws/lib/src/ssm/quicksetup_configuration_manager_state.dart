// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'quicksetup_configuration_manager_configuration_definition.dart';
import 'quicksetup_configuration_manager_status_summary.dart';
import 'quicksetup_configuration_manager_timeouts.dart';

/// Input properties used for looking up and filtering QuicksetupConfigurationManager resources.
class const QuicksetupConfigurationManagerState({
  /// Definition of the Quick Setup configuration that the configuration manager deploys. See `configurationDefinition` below.
  final pulumi.Input<QuicksetupConfigurationManagerConfigurationDefinition?>?
  configurationDefinition,

  /// Description of the configuration manager.
  final pulumi.Input<String?>? description,

  /// ARN of the Configuration Manager.
  final pulumi.Input<String?>? managerArn,

  /// Configuration manager name.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A summary of the state of the configuration manager. This includes deployment statuses, association statuses, drift statuses, health checks, and more. See `statusSummaries` below.
  final pulumi.Input<List<QuicksetupConfigurationManagerStatusSummary>?>?
  statusSummaries,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<QuicksetupConfigurationManagerTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            QuicksetupConfigurationManagerConfigurationDefinition,
            Map<String, dynamic>
          >(configurationDefinition, (value) => value.toMap()),
      'description': ?description,
      'managerArn': ?managerArn,
      'name': ?name,
      'region': ?region,
      'statusSummaries':
          ?pulumi.Input.mapOptionalInputValue<
            List<QuicksetupConfigurationManagerStatusSummary>,
            List<Map<String, dynamic>>
          >(
            statusSummaries,
            (value) =>
                pulumi.Input.encodeList<
                  QuicksetupConfigurationManagerStatusSummary,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            QuicksetupConfigurationManagerTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationDefinition: pulumi.decodeOptionalObjectInput(
        map['configurationDefinition'],
        QuicksetupConfigurationManagerConfigurationDefinition.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      managerArn: pulumi.decodeOptionalInput(
        map['managerArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      statusSummaries: pulumi.decodeOptionalInput(
        map['statusSummaries'],
        (value) => pulumi.decodeObjectList(
          value,
          QuicksetupConfigurationManagerStatusSummary.fromMap,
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        QuicksetupConfigurationManagerTimeouts.fromMap,
      ),
    );
  }
}
