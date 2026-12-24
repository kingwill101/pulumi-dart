// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anycast_ip_list_timeouts.dart';

/// Input properties used for looking up and filtering AnycastIpList resources.
class const AnycastIpListState({
  /// The static IP addresses that are allocated to the Anycast IP list.
  final pulumi.Input<List<String>?>? anycastIps,

  /// The Anycast IP list ARN.
  final pulumi.Input<String?>? arn,

  /// The current version of the Anycast IP list.
  final pulumi.Input<String?>? etag,

  /// The number of static IP addresses that are allocated to the Anycast IP list. Valid values: `3`, `21`.
  final pulumi.Input<int?>? ipCount,

  /// Name of the Anycast IP list.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Key-value tags for the place index. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<AnycastIpListTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anycastIps': ?anycastIps,
      'arn': ?arn,
      'etag': ?etag,
      'ipCount': ?ipCount,
      'name': ?name,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AnycastIpListTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anycastIps: pulumi.decodeOptionalInput(
        map['anycastIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      ipCount: pulumi.decodeOptionalInput(map['ipCount'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AnycastIpListTimeouts.fromMap,
      ),
    );
  }
}
