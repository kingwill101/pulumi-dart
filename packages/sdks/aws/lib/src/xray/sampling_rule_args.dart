// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_xray_sampling_rule_sampling_rule_args_doc}
/// The set of arguments for SamplingRule.
/// {@endtemplate}
/// {@macro pulumi_xray_sampling_rule_sampling_rule_args_doc}
class const SamplingRuleArgs({
  /// Matches attributes derived from the request.
  final pulumi.Input<Map<String, String>?>? attributes,

  /// Percentage of matching requests to instrument, after the reservoir is exhausted.
  required final pulumi.Input<double> fixedRate,

  /// Matches the hostname from a request URL.
  required final pulumi.Input<String> host,

  /// Matches the HTTP method of a request.
  required final pulumi.Input<String> httpMethod,

  /// Priority of the sampling rule.
  required final pulumi.Input<int> priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Fixed number of matching requests to instrument per second, prior to applying the fixed rate. The reservoir is not used directly by services, but applies to all services using the rule collectively.
  required final pulumi.Input<int> reservoirSize,

  /// Matches the ARN of the AWS resource on which the service runs.
  required final pulumi.Input<String> resourceArn,

  /// Name of the sampling rule.
  final pulumi.Input<String?>? ruleName,

  /// Matches the `name` that the service uses to identify itself in segments.
  required final pulumi.Input<String> serviceName,

  /// Matches the `origin` that the service uses to identify its type in segments.
  required final pulumi.Input<String> serviceType,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,

  /// Matches the path from a request URL.
  required final pulumi.Input<String> urlPath,

  /// Version of the sampling rule format (`1` )
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'fixedRate': fixedRate,
      'host': host,
      'httpMethod': httpMethod,
      'priority': priority,
      'region': ?region,
      'reservoirSize': reservoirSize,
      'resourceArn': resourceArn,
      'ruleName': ?ruleName,
      'serviceName': serviceName,
      'serviceType': serviceType,
      'tags': ?tags,
      'urlPath': urlPath,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      fixedRate: pulumi.decodeInput(map['fixedRate'], pulumi.decodeNumber),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      httpMethod: pulumi.decodeInput(map['httpMethod'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservoirSize: pulumi.decodeInput(map['reservoirSize'], pulumi.decodeInt),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      serviceType: pulumi.decodeInput(map['serviceType'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      urlPath: pulumi.decodeInput(map['urlPath'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
