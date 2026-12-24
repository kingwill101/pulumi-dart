// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_event_config.dart';

/// Input properties used for looking up and filtering Api resources.
class const ApiState({
  /// ARN of the Event API.
  final pulumi.Input<String?>? apiArn,

  /// ID of the Event API.
  final pulumi.Input<String?>? apiId,

  /// DNS configuration for the Event API.
  final pulumi.Input<Map<String, String>?>? dns,

  /// Configuration for the Event API. See `eventConfig` Block below.
  final pulumi.Input<ApiEventConfig?>? eventConfig,

  /// Name of the Event API.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Contact information for the owner of the Event API.
  final pulumi.Input<String?>? ownerContact,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of the associated WAF web ACL.
  final pulumi.Input<String?>? wafWebAclArn,

  /// Whether X-Ray tracing is enabled for the Event API.
  final pulumi.Input<bool?>? xrayEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiArn': ?apiArn,
      'apiId': ?apiId,
      'dns': ?dns,
      'eventConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEventConfig,
            Map<String, dynamic>
          >(eventConfig, (value) => value.toMap()),
      'name': ?name,
      'ownerContact': ?ownerContact,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'wafWebAclArn': ?wafWebAclArn,
      'xrayEnabled': ?xrayEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiArn: pulumi.decodeOptionalInput(map['apiArn'], pulumi.decodeString),
      apiId: pulumi.decodeOptionalInput(map['apiId'], pulumi.decodeString),
      dns: pulumi.decodeOptionalInput(
        map['dns'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      eventConfig: pulumi.decodeOptionalObjectInput(
        map['eventConfig'],
        ApiEventConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerContact: pulumi.decodeOptionalInput(
        map['ownerContact'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      wafWebAclArn: pulumi.decodeOptionalInput(
        map['wafWebAclArn'],
        pulumi.decodeString,
      ),
      xrayEnabled: pulumi.decodeOptionalInput(
        map['xrayEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
