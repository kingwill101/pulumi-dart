// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwareengine_v1_get_vmware_engine_network_args_doc}
/// Arguments for getVmwareEngineNetwork.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_v1_get_vmware_engine_network_args_doc}
class const GetVmwareEngineNetworkArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> vmwareEngineNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'vmwareEngineNetworkId': vmwareEngineNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      vmwareEngineNetworkId: pulumi.decodeInput(
        map['vmwareEngineNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
