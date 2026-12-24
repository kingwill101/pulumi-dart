// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicenetworking_vpc_service_controls_vpc_service_controls_args_doc}
/// The set of arguments for VpcServiceControls.
/// {@endtemplate}
/// {@macro pulumi_servicenetworking_vpc_service_controls_vpc_service_controls_args_doc}
class const VpcServiceControlsArgs({
  /// Desired VPC Service Controls state service producer VPC network, as
  /// described at the top of this page.
  required final pulumi.Input<bool> enabled,

  /// The network that the consumer is using to connect with services.
  required final pulumi.Input<String> network,

  /// The id of the Google Cloud project containing the consumer network.
  final pulumi.Input<String?>? project,

  /// The service that is managing peering connectivity for a service
  /// producer's organization. For Google services that support this
  /// functionality, this value is `servicenetworking.googleapis.com`.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'network': network,
      'project': ?project,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
