// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_cidr_options.dart';
import 'endpoint_load_balancer_options.dart';
import 'endpoint_network_interface_options.dart';
import 'endpoint_rds_options.dart';
import 'endpoint_sse_specification.dart';

/// Input properties used for looking up and filtering Endpoint resources.
class const EndpointState({
  /// DNS name for users to reach your application. This parameter is required if the endpoint type is `load-balancer` or `network-interface`.
  final pulumi.Input<String?>? applicationDomain,

  /// Type of attachment. Currently, only `vpc` is supported.
  final pulumi.Input<String?>? attachmentType,

  /// CIDR block details. This parameter is required if the endpoint type is `cidr`. See below.
  final pulumi.Input<EndpointCidrOptions?>? cidrOptions,

  /// Description for the Verified Access endpoint.
  final pulumi.Input<String?>? description,

  /// Returned if endpoint has a device trust provider attached.
  final pulumi.Input<String?>? deviceValidationDomain,

  /// ARN of the public TLS/SSL certificate in AWS Certificate Manager to associate with the endpoint. The CN in the certificate must match the DNS name your end users will use to reach your application. This parameter is required if the endpoint type is `load-balancer` or `network-interface`.
  final pulumi.Input<String?>? domainCertificateArn,

  /// DNS name that is generated for the endpoint.
  final pulumi.Input<String?>? endpointDomain,

  /// Custom identifier that is prepended to the DNS name that is generated for the endpoint.
  final pulumi.Input<String?>? endpointDomainPrefix,

  /// Type of Verified Access endpoint to create. Valid values are `load-balancer`, `network-interface`, `cidr`, and `rds`.
  final pulumi.Input<String?>? endpointType,

  /// Load balancer details. This parameter is required if the endpoint type is `load-balancer`. See below.
  final pulumi.Input<EndpointLoadBalancerOptions?>? loadBalancerOptions,

  /// Network interface details. This parameter is required if the endpoint type is `network-interface`. See below.
  final pulumi.Input<EndpointNetworkInterfaceOptions?>? networkInterfaceOptions,

  /// Policy document that is associated with this resource.
  final pulumi.Input<String?>? policyDocument,

  /// RDS details. This parameter is required if the endpoint type is `rds`. See below.
  final pulumi.Input<EndpointRdsOptions?>? rdsOptions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of the security groups IDs to associate with the Verified Access endpoint.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Options in use for server side encryption. See below.
  final pulumi.Input<EndpointSseSpecification?>? sseSpecification,

  /// Key-value tags for the Verified Access Endpoint. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of the Verified Access group to associate the endpoint with.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? verifiedAccessGroupId,

  /// ID of the Verified Access instance.
  final pulumi.Input<String?>? verifiedAccessInstanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationDomain': ?applicationDomain,
      'attachmentType': ?attachmentType,
      'cidrOptions':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointCidrOptions,
            Map<String, dynamic>
          >(cidrOptions, (value) => value.toMap()),
      'description': ?description,
      'deviceValidationDomain': ?deviceValidationDomain,
      'domainCertificateArn': ?domainCertificateArn,
      'endpointDomain': ?endpointDomain,
      'endpointDomainPrefix': ?endpointDomainPrefix,
      'endpointType': ?endpointType,
      'loadBalancerOptions':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointLoadBalancerOptions,
            Map<String, dynamic>
          >(loadBalancerOptions, (value) => value.toMap()),
      'networkInterfaceOptions':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointNetworkInterfaceOptions,
            Map<String, dynamic>
          >(networkInterfaceOptions, (value) => value.toMap()),
      'policyDocument': ?policyDocument,
      'rdsOptions':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointRdsOptions,
            Map<String, dynamic>
          >(rdsOptions, (value) => value.toMap()),
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'sseSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointSseSpecification,
            Map<String, dynamic>
          >(sseSpecification, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'verifiedAccessGroupId': ?verifiedAccessGroupId,
      'verifiedAccessInstanceId': ?verifiedAccessInstanceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationDomain: pulumi.decodeOptionalInput(
        map['applicationDomain'],
        pulumi.decodeString,
      ),
      attachmentType: pulumi.decodeOptionalInput(
        map['attachmentType'],
        pulumi.decodeString,
      ),
      cidrOptions: pulumi.decodeOptionalObjectInput(
        map['cidrOptions'],
        EndpointCidrOptions.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceValidationDomain: pulumi.decodeOptionalInput(
        map['deviceValidationDomain'],
        pulumi.decodeString,
      ),
      domainCertificateArn: pulumi.decodeOptionalInput(
        map['domainCertificateArn'],
        pulumi.decodeString,
      ),
      endpointDomain: pulumi.decodeOptionalInput(
        map['endpointDomain'],
        pulumi.decodeString,
      ),
      endpointDomainPrefix: pulumi.decodeOptionalInput(
        map['endpointDomainPrefix'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      loadBalancerOptions: pulumi.decodeOptionalObjectInput(
        map['loadBalancerOptions'],
        EndpointLoadBalancerOptions.fromMap,
      ),
      networkInterfaceOptions: pulumi.decodeOptionalObjectInput(
        map['networkInterfaceOptions'],
        EndpointNetworkInterfaceOptions.fromMap,
      ),
      policyDocument: pulumi.decodeOptionalInput(
        map['policyDocument'],
        pulumi.decodeString,
      ),
      rdsOptions: pulumi.decodeOptionalObjectInput(
        map['rdsOptions'],
        EndpointRdsOptions.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sseSpecification: pulumi.decodeOptionalObjectInput(
        map['sseSpecification'],
        EndpointSseSpecification.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      verifiedAccessGroupId: pulumi.decodeOptionalInput(
        map['verifiedAccessGroupId'],
        pulumi.decodeString,
      ),
      verifiedAccessInstanceId: pulumi.decodeOptionalInput(
        map['verifiedAccessInstanceId'],
        pulumi.decodeString,
      ),
    );
  }
}
