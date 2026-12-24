// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_network_edge_security_service_compute_beta_args_doc}
/// Arguments for getNetworkEdgeSecurityService.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_network_edge_security_service_compute_beta_args_doc}
class const GetNetworkEdgeSecurityServiceComputeBetaArgs({
  required final pulumi.Input<String> networkEdgeSecurityService,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkEdgeSecurityService': networkEdgeSecurityService,
      'project': ?project,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkEdgeSecurityService: pulumi.decodeInput(
        map['networkEdgeSecurityService'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
