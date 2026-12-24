// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_model.dart';
import 'vmware_migrate_agent_model_custom_properties.dart';

/// MigrateAgent model properties.
class const MigrateAgentModelProperties({
  /// Identity model.
  final pulumi.Input<IdentityModel?>? authenticationIdentity,

  /// MigrateAgent model custom properties.
  final pulumi.Input<VMwareMigrateAgentModelCustomProperties?>?
  customProperties,

  /// Gets or sets the machine Id where MigrateAgent is running.
  final pulumi.Input<String?>? machineId,

  /// Gets or sets the machine name where MigrateAgent is running.
  final pulumi.Input<String?>? machineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityModel,
            Map<String, dynamic>
          >(authenticationIdentity, (value) => value.toMap()),
      'customProperties':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareMigrateAgentModelCustomProperties,
            Map<String, dynamic>
          >(customProperties, (value) => value.toMap()),
      'machineId': ?machineId,
      'machineName': ?machineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationIdentity: pulumi.decodeOptionalObjectInput(
        map['authenticationIdentity'],
        IdentityModel.fromMap,
      ),
      customProperties: pulumi.decodeOptionalObjectInput(
        map['customProperties'],
        VMwareMigrateAgentModelCustomProperties.fromMap,
      ),
      machineId: pulumi.decodeOptionalInput(
        map['machineId'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeOptionalInput(
        map['machineName'],
        pulumi.decodeString,
      ),
    );
  }
}
