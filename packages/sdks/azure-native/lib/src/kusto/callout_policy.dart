// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for external callout policies, including URI patterns, access types, and service types.
class const CalloutPolicy({
  /// Type of the callout service, specifying the kind of external resource or service being accessed.
  final pulumi.Input<dynamic>? calloutType,

  /// Regular expression or FQDN pattern for the callout URI.
  final pulumi.Input<String?>? calloutUriRegex,

  /// Indicates whether outbound access is permitted for the specified URI pattern.
  final pulumi.Input<dynamic>? outboundAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'calloutType': ?calloutType,
      'calloutUriRegex': ?calloutUriRegex,
      'outboundAccess': ?outboundAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      calloutType: pulumi.decodeOptionalInput(
        map['calloutType'],
        (value) => value,
      ),
      calloutUriRegex: pulumi.decodeOptionalInput(
        map['calloutUriRegex'],
        pulumi.decodeString,
      ),
      outboundAccess: pulumi.decodeOptionalInput(
        map['outboundAccess'],
        (value) => value,
      ),
    );
  }
}
