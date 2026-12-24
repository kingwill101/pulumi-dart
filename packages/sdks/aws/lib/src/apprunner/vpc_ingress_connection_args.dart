// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_ingress_connection_ingress_vpc_configuration.dart';

/// {@template pulumi_apprunner_vpc_ingress_connection_vpc_ingress_connection_args_doc}
/// The set of arguments for VpcIngressConnection.
/// {@endtemplate}
/// {@macro pulumi_apprunner_vpc_ingress_connection_vpc_ingress_connection_args_doc}
class const VpcIngressConnectionArgs({
  /// Specifications for the customer’s Amazon VPC and the related AWS PrivateLink VPC endpoint that are used to create the VPC Ingress Connection resource. See `ingressVpcConfiguration` Block below for more details.
  required final pulumi.Input<VpcIngressConnectionIngressVpcConfiguration>
  ingressVpcConfiguration,

  /// Name for the VPC Ingress Connection resource. It must be unique across all the active VPC Ingress Connections in your AWS account in the AWS Region.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN for this App Runner service that is used to create the VPC Ingress Connection resource.
  required final pulumi.Input<String> serviceArn,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingressVpcConfiguration':
          pulumi.Input.mapInputValue<
            VpcIngressConnectionIngressVpcConfiguration,
            Map<String, dynamic>
          >(ingressVpcConfiguration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'serviceArn': serviceArn,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingressVpcConfiguration: pulumi.decodeObjectInput(
        map['ingressVpcConfiguration'],
        VpcIngressConnectionIngressVpcConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceArn: pulumi.decodeInput(map['serviceArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
