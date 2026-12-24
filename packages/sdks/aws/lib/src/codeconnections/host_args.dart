// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'host_timeouts.dart';
import 'host_vpc_configuration.dart';

/// {@template pulumi_codeconnections_host_host_args_doc}
/// The set of arguments for Host.
/// {@endtemplate}
/// {@macro pulumi_codeconnections_host_host_args_doc}
class const HostArgs({
  /// The name of the host to be created. The name must be unique in the calling AWS account.
  final pulumi.Input<String?>? name,

  /// The endpoint of the infrastructure to be represented by the host after it is created.
  required final pulumi.Input<String> providerEndpoint,

  /// The name of the external provider where your third-party code repository is configured.
  required final pulumi.Input<String> providerType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<HostTimeouts?>? timeouts,

  /// The VPC configuration to be provisioned for the host. A VPC must be configured, and the infrastructure to be represented by the host must already be connected to the VPC.
  final pulumi.Input<HostVpcConfiguration?>? vpcConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'providerEndpoint': providerEndpoint,
      'providerType': providerType,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            HostTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            HostVpcConfiguration,
            Map<String, dynamic>
          >(vpcConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      providerEndpoint: pulumi.decodeInput(
        map['providerEndpoint'],
        pulumi.decodeString,
      ),
      providerType: pulumi.decodeInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        HostTimeouts.fromMap,
      ),
      vpcConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpcConfiguration'],
        HostVpcConfiguration.fromMap,
      ),
    );
  }
}
