// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_model.dart';
import 'vmware_dra_model_custom_properties.dart';

/// Dra model properties.
class const DraModelProperties({
  /// Identity model.
  required final pulumi.Input<IdentityModel> authenticationIdentity,

  /// Dra model custom properties.
  required final pulumi.Input<VMwareDraModelCustomProperties> customProperties,

  /// Gets or sets the machine Id where Dra is running.
  required final pulumi.Input<String> machineId,

  /// Gets or sets the machine name where Dra is running.
  required final pulumi.Input<String> machineName,

  /// Identity model.
  required final pulumi.Input<IdentityModel> resourceAccessIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationIdentity':
          pulumi.Input.mapInputValue<IdentityModel, Map<String, dynamic>>(
            authenticationIdentity,
            (value) => value.toMap(),
          ),
      'customProperties':
          pulumi.Input.mapInputValue<
            VMwareDraModelCustomProperties,
            Map<String, dynamic>
          >(customProperties, (value) => value.toMap()),
      'machineId': machineId,
      'machineName': machineName,
      'resourceAccessIdentity':
          pulumi.Input.mapInputValue<IdentityModel, Map<String, dynamic>>(
            resourceAccessIdentity,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationIdentity: pulumi.decodeObjectInput(
        map['authenticationIdentity'],
        IdentityModel.fromMap,
      ),
      customProperties: pulumi.decodeObjectInput(
        map['customProperties'],
        VMwareDraModelCustomProperties.fromMap,
      ),
      machineId: pulumi.decodeInput(map['machineId'], pulumi.decodeString),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      resourceAccessIdentity: pulumi.decodeObjectInput(
        map['resourceAccessIdentity'],
        IdentityModel.fromMap,
      ),
    );
  }
}
