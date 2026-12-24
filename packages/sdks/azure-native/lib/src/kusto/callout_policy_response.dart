// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for external callout policies, including URI patterns, access types, and service types.
class const CalloutPolicyResponse({
  /// Unique identifier for the callout configuration.
  required final pulumi.Input<String> calloutId,

  /// Type of the callout service, specifying the kind of external resource or service being accessed.
  final pulumi.Input<String?>? calloutType,

  /// Regular expression or FQDN pattern for the callout URI.
  final pulumi.Input<String?>? calloutUriRegex,

  /// Indicates whether outbound access is permitted for the specified URI pattern.
  final pulumi.Input<String?>? outboundAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'calloutId': calloutId,
      'calloutType': ?calloutType,
      'calloutUriRegex': ?calloutUriRegex,
      'outboundAccess': ?outboundAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      calloutId: pulumi.decodeInput(map['calloutId'], pulumi.decodeString),
      calloutType: pulumi.decodeOptionalInput(
        map['calloutType'],
        pulumi.decodeString,
      ),
      calloutUriRegex: pulumi.decodeOptionalInput(
        map['calloutUriRegex'],
        pulumi.decodeString,
      ),
      outboundAccess: pulumi.decodeOptionalInput(
        map['outboundAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
