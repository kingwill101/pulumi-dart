// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action.dart';
import 'certificate.dart';
import 'mutual_authentication.dart';

/// Definition of awsElasticLoadBalancingV2Listener
class const AwsElasticLoadBalancingV2ListenerProperties({
  /// [TLS listener] The name of the Application-Layer Protocol Negotiation (ALPN) policy.
  final pulumi.Input<List<String>?>? alpnPolicy,

  /// The default SSL server certificate for a secure listener. You must provide exactly one certificate if the listener protocol is HTTPS or TLS. To create a certificate list for a secure listener, use [AWS::ElasticLoadBalancingV2::ListenerCertificate](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-elasticloadbalancingv2-listenercertificate.html).
  final pulumi.Input<List<Certificate>?>? certificates,

  /// The actions for the default rule. You cannot define a condition for a default rule. To create additional rules for an Application Load Balancer, use [AWS::ElasticLoadBalancingV2::ListenerRule](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-elasticloadbalancingv2-listenerrule.html).
  final pulumi.Input<List<Action>?>? defaultActions,

  /// Property listenerArn
  final pulumi.Input<String?>? listenerArn,

  /// The Amazon Resource Name (ARN) of the load balancer.
  final pulumi.Input<String?>? loadBalancerArn,

  /// The mutual authentication configuration information. Specifies the configuration information for mutual authentication.
  final pulumi.Input<MutualAuthentication?>? mutualAuthentication,

  /// The port on which the load balancer is listening. You cannot specify a port for a Gateway Load Balancer.
  final pulumi.Input<int?>? port,

  /// The protocol for connections from clients to the load balancer. For Application Load Balancers, the supported protocols are HTTP and HTTPS. For Network Load Balancers, the supported protocols are TCP, TLS, UDP, and TCP_UDP. You can’t specify the UDP or TCP_UDP protocol if dual-stack mode is enabled. You cannot specify a protocol for a Gateway Load Balancer.
  final pulumi.Input<String?>? protocol,

  /// [HTTPS and TLS listeners] The security policy that defines which protocols and ciphers are supported. Updating the security policy can result in interruptions if the load balancer is handling a high volume of traffic. For more information, see [Security policies](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/create-https-listener.html#describe-ssl-policies) in the *Application Load Balancers Guide* and [Security policies](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/create-tls-listener.html#describe-ssl-policies) in the *Network Load Balancers Guide*.
  final pulumi.Input<String?>? sslPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alpnPolicy': ?alpnPolicy,
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<Certificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<Certificate, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'defaultActions':
          ?pulumi.Input.mapOptionalInputValue<List<Action>, List<String>>(
            defaultActions,
            (value) => pulumi.Input.encodeList<Action, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'listenerArn': ?listenerArn,
      'loadBalancerArn': ?loadBalancerArn,
      'mutualAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            MutualAuthentication,
            Map<String, dynamic>
          >(mutualAuthentication, (value) => value.toMap()),
      'port': ?port,
      'protocol': ?protocol,
      'sslPolicy': ?sslPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alpnPolicy: pulumi.decodeOptionalInput(
        map['alpnPolicy'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(value, Certificate.fromMap),
      ),
      defaultActions: pulumi.decodeOptionalInput(
        map['defaultActions'],
        (value) => pulumi.decodeEnumList(value, Action.fromValue),
      ),
      listenerArn: pulumi.decodeOptionalInput(
        map['listenerArn'],
        pulumi.decodeString,
      ),
      loadBalancerArn: pulumi.decodeOptionalInput(
        map['loadBalancerArn'],
        pulumi.decodeString,
      ),
      mutualAuthentication: pulumi.decodeOptionalObjectInput(
        map['mutualAuthentication'],
        MutualAuthentication.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      sslPolicy: pulumi.decodeOptionalInput(
        map['sslPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
