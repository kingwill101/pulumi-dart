// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AutomanageConfigurationAssignment resources.
class const AutomanageConfigurationAssignmentState({
  /// The ARM resource ID of the Arc Machine to assign the Automanage Configuration to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? arcMachineId,

  /// The ARM resource ID of the Automanage Configuration to assign to the Virtual Machine. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** For a successful creation of this resource, locate "Automanage API Access" app within your Entra ID tenant. Make sure it's granted access to the scope that includes the arc server.
  final pulumi.Input<String?>? configurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcMachineId': ?arcMachineId,
      'configurationId': ?configurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcMachineId: pulumi.decodeOptionalInput(
        map['arcMachineId'],
        pulumi.decodeString,
      ),
      configurationId: pulumi.decodeOptionalInput(
        map['configurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
