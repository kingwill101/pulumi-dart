// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_negotiation_policy_attribute.dart';

/// {@template pulumi_elb_ssl_negotiation_policy_ssl_negotiation_policy_args_doc}
/// The set of arguments for SslNegotiationPolicy.
/// {@endtemplate}
/// {@macro pulumi_elb_ssl_negotiation_policy_ssl_negotiation_policy_args_doc}
class const SslNegotiationPolicyArgs({
  /// An SSL Negotiation policy attribute. Each has two properties:
  final pulumi.Input<List<SslNegotiationPolicyAttribute>?>? attributes,

  /// The load balancer port to which the policy
  /// should be applied. This must be an active listener on the load
  /// balancer.
  required final pulumi.Input<int> lbPort,

  /// The load balancer to which the policy
  /// should be attached.
  required final pulumi.Input<String> loadBalancer,

  /// The name of the SSL negotiation policy.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of arbitrary keys and values that, when changed, will trigger a redeployment.
  ///
  /// To set your attributes, please see the [AWS Elastic Load Balancing Developer Guide](http://docs.aws.amazon.com/ElasticLoadBalancing/latest/DeveloperGuide/elb-security-policy-table.html) for a listing of the supported SSL protocols, SSL options, and SSL ciphers.
  ///
  /// &gt; **NOTE:** The AWS documentation references Server Order Preference, which the AWS Elastic Load Balancing API refers to as `Server-Defined-Cipher-Order`. If you wish to set Server Order Preference, use this value instead.
  final pulumi.Input<Map<String, String>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SslNegotiationPolicyAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  SslNegotiationPolicyAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lbPort': lbPort,
      'loadBalancer': loadBalancer,
      'name': ?name,
      'region': ?region,
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          SslNegotiationPolicyAttribute.fromMap,
        ),
      ),
      lbPort: pulumi.decodeInput(map['lbPort'], pulumi.decodeInt),
      loadBalancer: pulumi.decodeInput(
        map['loadBalancer'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
