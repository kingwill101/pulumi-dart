// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_ingress_connection_ingress_vpc_configuration.dart';

/// Input properties used for looking up and filtering VpcIngressConnection resources.
class const VpcIngressConnectionState({
  /// ARN of the VPC Ingress Connection.
  final pulumi.Input<String?>? arn,

  /// Domain name associated with the VPC Ingress Connection resource.
  final pulumi.Input<String?>? domainName,

  /// Specifications for the customer’s Amazon VPC and the related AWS PrivateLink VPC endpoint that are used to create the VPC Ingress Connection resource. See `ingressVpcConfiguration` Block below for more details.
  final pulumi.Input<VpcIngressConnectionIngressVpcConfiguration?>?
  ingressVpcConfiguration,

  /// Name for the VPC Ingress Connection resource. It must be unique across all the active VPC Ingress Connections in your AWS account in the AWS Region.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN for this App Runner service that is used to create the VPC Ingress Connection resource.
  final pulumi.Input<String?>? serviceArn,

  /// Current status of the VPC Ingress Connection.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'domainName': ?domainName,
      'ingressVpcConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VpcIngressConnectionIngressVpcConfiguration,
            Map<String, dynamic>
          >(ingressVpcConfiguration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'serviceArn': ?serviceArn,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      ingressVpcConfiguration: pulumi.decodeOptionalObjectInput(
        map['ingressVpcConfiguration'],
        VpcIngressConnectionIngressVpcConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceArn: pulumi.decodeOptionalInput(
        map['serviceArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
