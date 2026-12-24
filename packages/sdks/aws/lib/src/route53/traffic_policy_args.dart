// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_traffic_policy_traffic_policy_args_doc}
/// The set of arguments for TrafficPolicy.
/// {@endtemplate}
/// {@macro pulumi_route53_traffic_policy_traffic_policy_args_doc}
class const TrafficPolicyArgs({
  /// Comment for the traffic policy.
  final pulumi.Input<String?>? comment,

  /// Policy document. This is a JSON formatted string. For more information about building Route53 traffic policy documents, see the [AWS Route53 Traffic Policy document format](https://docs.aws.amazon.com/Route53/latest/APIReference/api-policies-traffic-policy-document-format.html)
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> document,

  /// Name of the traffic policy.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'document': document,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      document: pulumi.decodeInput(map['document'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
