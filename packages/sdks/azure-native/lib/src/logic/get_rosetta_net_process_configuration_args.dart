// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_get_rosetta_net_process_configuration_args_doc}
/// Arguments for getRosettaNetProcessConfiguration.
/// {@endtemplate}
/// {@macro pulumi_logic_get_rosetta_net_process_configuration_args_doc}
class const GetRosettaNetProcessConfigurationArgs({
  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The integration account RosettaNetProcessConfiguration name.
  required final pulumi.Input<String> rosettaNetProcessConfigurationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationAccountName': integrationAccountName,
      'resourceGroupName': resourceGroupName,
      'rosettaNetProcessConfigurationName': rosettaNetProcessConfigurationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rosettaNetProcessConfigurationName: pulumi.decodeInput(
        map['rosettaNetProcessConfigurationName'],
        pulumi.decodeString,
      ),
    );
  }
}
