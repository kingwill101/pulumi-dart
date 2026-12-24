// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_source.dart';
import 'dsc_configuration_parameter.dart';

/// {@template pulumi_automation_dsc_configuration_args_doc}
/// The set of arguments for DscConfiguration.
/// {@endtemplate}
/// {@macro pulumi_automation_dsc_configuration_args_doc}
class const DscConfigurationArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The configuration name.
  final pulumi.Input<String?>? configurationName,

  /// Gets or sets the description of the configuration.
  final pulumi.Input<String?>? description,

  /// Gets or sets the location of the resource.
  final pulumi.Input<String?>? location,

  /// Gets or sets progress log option.
  final pulumi.Input<bool?>? logProgress,

  /// Gets or sets verbose log option.
  final pulumi.Input<bool?>? logVerbose,

  /// Gets or sets name of the resource.
  final pulumi.Input<String?>? name,

  /// Gets or sets the configuration parameters.
  final pulumi.Input<Map<String, DscConfigurationParameter>?>? parameters,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the source.
  required final pulumi.Input<ContentSource> source,

  /// Gets or sets the tags attached to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'configurationName': ?configurationName,
      'description': ?description,
      'location': ?location,
      'logProgress': ?logProgress,
      'logVerbose': ?logVerbose,
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DscConfigurationParameter>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DscConfigurationParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'source': pulumi.Input.mapInputValue<ContentSource, Map<String, dynamic>>(
        source,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      configurationName: pulumi.decodeOptionalInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logProgress: pulumi.decodeOptionalInput(
        map['logProgress'],
        pulumi.decodeBool,
      ),
      logVerbose: pulumi.decodeOptionalInput(
        map['logVerbose'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, DscConfigurationParameter.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeObjectInput(map['source'], ContentSource.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
