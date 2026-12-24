// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anycast_ip_list_timeouts.dart';

/// {@template pulumi_cloudfront_anycast_ip_list_anycast_ip_list_args_doc}
/// The set of arguments for AnycastIpList.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_anycast_ip_list_anycast_ip_list_args_doc}
class const AnycastIpListArgs({
  /// The number of static IP addresses that are allocated to the Anycast IP list. Valid values: `3`, `21`.
  required final pulumi.Input<int> ipCount,

  /// Name of the Anycast IP list.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Key-value tags for the place index. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AnycastIpListTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipCount': ipCount,
      'name': ?name,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AnycastIpListTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipCount: pulumi.decodeInput(map['ipCount'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AnycastIpListTimeouts.fromMap,
      ),
    );
  }
}
