// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_source.dart';
import 'dsc_configuration_association_property.dart';

/// {@template pulumi_automation_dsc_node_configuration_args_doc}
/// The set of arguments for DscNodeConfiguration.
/// {@endtemplate}
/// {@macro pulumi_automation_dsc_node_configuration_args_doc}
class const DscNodeConfigurationArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// Gets or sets the configuration of the node.
  required final pulumi.Input<DscConfigurationAssociationProperty>
  configuration,

  /// If a new build version of NodeConfiguration is required.
  final pulumi.Input<bool?>? incrementNodeConfigurationBuild,

  /// Name of the node configuration.
  final pulumi.Input<String?>? name,

  /// The Dsc node configuration name.
  final pulumi.Input<String?>? nodeConfigurationName,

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
      'configuration':
          pulumi.Input.mapInputValue<
            DscConfigurationAssociationProperty,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'incrementNodeConfigurationBuild': ?incrementNodeConfigurationBuild,
      'name': ?name,
      'nodeConfigurationName': ?nodeConfigurationName,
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
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        DscConfigurationAssociationProperty.fromMap,
      ),
      incrementNodeConfigurationBuild: pulumi.decodeOptionalInput(
        map['incrementNodeConfigurationBuild'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeConfigurationName: pulumi.decodeOptionalInput(
        map['nodeConfigurationName'],
        pulumi.decodeString,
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
