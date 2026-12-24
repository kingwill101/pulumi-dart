// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rosetta_net_pip_activity_settings.dart';
import 'rosetta_net_pip_role_settings.dart';

/// {@template pulumi_logic_rosetta_net_process_configuration_args_doc}
/// The set of arguments for RosettaNetProcessConfiguration.
/// {@endtemplate}
/// {@macro pulumi_logic_rosetta_net_process_configuration_args_doc}
class const RosettaNetProcessConfigurationArgs({
  /// The RosettaNet process configuration activity settings.
  required final pulumi.Input<RosettaNetPipActivitySettings> activitySettings,

  /// The integration account RosettaNet ProcessConfiguration properties.
  final pulumi.Input<String?>? description,

  /// The RosettaNet initiator role settings.
  required final pulumi.Input<RosettaNetPipRoleSettings> initiatorRoleSettings,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The metadata.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The integration account RosettaNet process code.
  required final pulumi.Input<String> processCode,

  /// The integration account RosettaNet process name.
  required final pulumi.Input<String> processName,

  /// The integration account RosettaNet process version.
  required final pulumi.Input<String> processVersion,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The RosettaNet responder role settings.
  required final pulumi.Input<RosettaNetPipRoleSettings> responderRoleSettings,

  /// The integration account RosettaNet ProcessConfiguration name.
  final pulumi.Input<String?>? rosettaNetProcessConfigurationName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activitySettings':
          pulumi.Input.mapInputValue<
            RosettaNetPipActivitySettings,
            Map<String, dynamic>
          >(activitySettings, (value) => value.toMap()),
      'description': ?description,
      'initiatorRoleSettings':
          pulumi.Input.mapInputValue<
            RosettaNetPipRoleSettings,
            Map<String, dynamic>
          >(initiatorRoleSettings, (value) => value.toMap()),
      'integrationAccountName': integrationAccountName,
      'location': ?location,
      'metadata': ?metadata,
      'processCode': processCode,
      'processName': processName,
      'processVersion': processVersion,
      'resourceGroupName': resourceGroupName,
      'responderRoleSettings':
          pulumi.Input.mapInputValue<
            RosettaNetPipRoleSettings,
            Map<String, dynamic>
          >(responderRoleSettings, (value) => value.toMap()),
      'rosettaNetProcessConfigurationName': ?rosettaNetProcessConfigurationName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activitySettings: pulumi.decodeObjectInput(
        map['activitySettings'],
        RosettaNetPipActivitySettings.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      initiatorRoleSettings: pulumi.decodeObjectInput(
        map['initiatorRoleSettings'],
        RosettaNetPipRoleSettings.fromMap,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      processCode: pulumi.decodeInput(map['processCode'], pulumi.decodeString),
      processName: pulumi.decodeInput(map['processName'], pulumi.decodeString),
      processVersion: pulumi.decodeInput(
        map['processVersion'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      responderRoleSettings: pulumi.decodeObjectInput(
        map['responderRoleSettings'],
        RosettaNetPipRoleSettings.fromMap,
      ),
      rosettaNetProcessConfigurationName: pulumi.decodeOptionalInput(
        map['rosettaNetProcessConfigurationName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
