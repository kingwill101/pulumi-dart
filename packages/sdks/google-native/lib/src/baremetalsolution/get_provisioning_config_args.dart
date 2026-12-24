// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_baremetalsolution_v2_get_provisioning_config_args_doc}
/// Arguments for getProvisioningConfig.
/// {@endtemplate}
/// {@macro pulumi_baremetalsolution_v2_get_provisioning_config_args_doc}
class const GetProvisioningConfigArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> provisioningConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'provisioningConfigId': provisioningConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      provisioningConfigId: pulumi.decodeInput(
        map['provisioningConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
