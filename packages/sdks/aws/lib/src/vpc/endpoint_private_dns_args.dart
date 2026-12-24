// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vpc_endpoint_private_dns_endpoint_private_dns_args_doc}
/// The set of arguments for EndpointPrivateDns.
/// {@endtemplate}
/// {@macro pulumi_vpc_endpoint_private_dns_endpoint_private_dns_args_doc}
class const EndpointPrivateDnsArgs({
  /// Whether to associate a private hosted zone with the VPC. Only applicable for `Interface` endpoints.
  required final pulumi.Input<bool> privateDnsEnabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// VPC endpoint identifier.
  required final pulumi.Input<String> vpcEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateDnsEnabled': privateDnsEnabled,
      'region': ?region,
      'vpcEndpointId': vpcEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateDnsEnabled: pulumi.decodeInput(
        map['privateDnsEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcEndpointId: pulumi.decodeInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
