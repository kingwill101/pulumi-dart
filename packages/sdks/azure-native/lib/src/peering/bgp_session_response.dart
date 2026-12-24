// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties that define a BGP session.
class const BgpSessionResponse({
  /// The maximum number of prefixes advertised over the IPv4 session.
  final pulumi.Input<int?>? maxPrefixesAdvertisedV4,

  /// The maximum number of prefixes advertised over the IPv6 session.
  final pulumi.Input<int?>? maxPrefixesAdvertisedV6,

  /// The MD5 authentication key of the session.
  final pulumi.Input<String?>? md5AuthenticationKey,

  /// The IPv4 session address on Microsoft's end.
  final pulumi.Input<String?>? microsoftSessionIPv4Address,

  /// The IPv6 session address on Microsoft's end.
  final pulumi.Input<String?>? microsoftSessionIPv6Address,

  /// The IPv4 session address on peer's end.
  final pulumi.Input<String?>? peerSessionIPv4Address,

  /// The IPv6 session address on peer's end.
  final pulumi.Input<String?>? peerSessionIPv6Address,

  /// The IPv4 prefix that contains both ends' IPv4 addresses.
  final pulumi.Input<String?>? sessionPrefixV4,

  /// The IPv6 prefix that contains both ends' IPv6 addresses.
  final pulumi.Input<String?>? sessionPrefixV6,

  /// The state of the IPv4 session.
  required final pulumi.Input<String> sessionStateV4,

  /// The state of the IPv6 session.
  required final pulumi.Input<String> sessionStateV6,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxPrefixesAdvertisedV4': ?maxPrefixesAdvertisedV4,
      'maxPrefixesAdvertisedV6': ?maxPrefixesAdvertisedV6,
      'md5AuthenticationKey': ?md5AuthenticationKey,
      'microsoftSessionIPv4Address': ?microsoftSessionIPv4Address,
      'microsoftSessionIPv6Address': ?microsoftSessionIPv6Address,
      'peerSessionIPv4Address': ?peerSessionIPv4Address,
      'peerSessionIPv6Address': ?peerSessionIPv6Address,
      'sessionPrefixV4': ?sessionPrefixV4,
      'sessionPrefixV6': ?sessionPrefixV6,
      'sessionStateV4': sessionStateV4,
      'sessionStateV6': sessionStateV6,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPrefixesAdvertisedV4: pulumi.decodeOptionalInput(
        map['maxPrefixesAdvertisedV4'],
        pulumi.decodeInt,
      ),
      maxPrefixesAdvertisedV6: pulumi.decodeOptionalInput(
        map['maxPrefixesAdvertisedV6'],
        pulumi.decodeInt,
      ),
      md5AuthenticationKey: pulumi.decodeOptionalInput(
        map['md5AuthenticationKey'],
        pulumi.decodeString,
      ),
      microsoftSessionIPv4Address: pulumi.decodeOptionalInput(
        map['microsoftSessionIPv4Address'],
        pulumi.decodeString,
      ),
      microsoftSessionIPv6Address: pulumi.decodeOptionalInput(
        map['microsoftSessionIPv6Address'],
        pulumi.decodeString,
      ),
      peerSessionIPv4Address: pulumi.decodeOptionalInput(
        map['peerSessionIPv4Address'],
        pulumi.decodeString,
      ),
      peerSessionIPv6Address: pulumi.decodeOptionalInput(
        map['peerSessionIPv6Address'],
        pulumi.decodeString,
      ),
      sessionPrefixV4: pulumi.decodeOptionalInput(
        map['sessionPrefixV4'],
        pulumi.decodeString,
      ),
      sessionPrefixV6: pulumi.decodeOptionalInput(
        map['sessionPrefixV6'],
        pulumi.decodeString,
      ),
      sessionStateV4: pulumi.decodeInput(
        map['sessionStateV4'],
        pulumi.decodeString,
      ),
      sessionStateV6: pulumi.decodeInput(
        map['sessionStateV6'],
        pulumi.decodeString,
      ),
    );
  }
}
