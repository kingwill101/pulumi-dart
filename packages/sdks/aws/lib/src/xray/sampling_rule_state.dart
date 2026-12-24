// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SamplingRule resources.
class const SamplingRuleState({
  /// ARN of the sampling rule.
  final pulumi.Input<String?>? arn,

  /// Matches attributes derived from the request.
  final pulumi.Input<Map<String, String>?>? attributes,

  /// Percentage of matching requests to instrument, after the reservoir is exhausted.
  final pulumi.Input<double?>? fixedRate,

  /// Matches the hostname from a request URL.
  final pulumi.Input<String?>? host,

  /// Matches the HTTP method of a request.
  final pulumi.Input<String?>? httpMethod,

  /// Priority of the sampling rule.
  final pulumi.Input<int?>? priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Fixed number of matching requests to instrument per second, prior to applying the fixed rate. The reservoir is not used directly by services, but applies to all services using the rule collectively.
  final pulumi.Input<int?>? reservoirSize,

  /// Matches the ARN of the AWS resource on which the service runs.
  final pulumi.Input<String?>? resourceArn,

  /// Name of the sampling rule.
  final pulumi.Input<String?>? ruleName,

  /// Matches the `name` that the service uses to identify itself in segments.
  final pulumi.Input<String?>? serviceName,

  /// Matches the `origin` that the service uses to identify its type in segments.
  final pulumi.Input<String?>? serviceType,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Matches the path from a request URL.
  final pulumi.Input<String?>? urlPath,

  /// Version of the sampling rule format (`1` )
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attributes': ?attributes,
      'fixedRate': ?fixedRate,
      'host': ?host,
      'httpMethod': ?httpMethod,
      'priority': ?priority,
      'region': ?region,
      'reservoirSize': ?reservoirSize,
      'resourceArn': ?resourceArn,
      'ruleName': ?ruleName,
      'serviceName': ?serviceName,
      'serviceType': ?serviceType,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'urlPath': ?urlPath,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      fixedRate: pulumi.decodeOptionalInput(
        map['fixedRate'],
        pulumi.decodeNumber,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      httpMethod: pulumi.decodeOptionalInput(
        map['httpMethod'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservoirSize: pulumi.decodeOptionalInput(
        map['reservoirSize'],
        pulumi.decodeInt,
      ),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceType: pulumi.decodeOptionalInput(
        map['serviceType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      urlPath: pulumi.decodeOptionalInput(map['urlPath'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
