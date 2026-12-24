// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TrafficPolicy resources.
class const TrafficPolicyState({
  /// ARN of the traffic policy.
  final pulumi.Input<String?>? arn,

  /// Comment for the traffic policy.
  final pulumi.Input<String?>? comment,

  /// Policy document. This is a JSON formatted string. For more information about building Route53 traffic policy documents, see the [AWS Route53 Traffic Policy document format](https://docs.aws.amazon.com/Route53/latest/APIReference/api-policies-traffic-policy-document-format.html)
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? document,

  /// Name of the traffic policy.
  final pulumi.Input<String?>? name,

  /// DNS type of the resource record sets that Amazon Route 53 creates when you use a traffic policy to create a traffic policy instance.
  final pulumi.Input<String?>? type,

  /// Version number of the traffic policy. This value is automatically incremented by AWS after each update of this resource.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'comment': ?comment,
      'document': ?document,
      'name': ?name,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      document: pulumi.decodeOptionalInput(
        map['document'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
