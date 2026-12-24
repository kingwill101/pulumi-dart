// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the condition that can be filtered using the selected IPs.
class const IpMatchConditionResponse({
  /// The List of IP Group Names that need to be matched.
  final pulumi.Input<List<String>?>? ipGroupNames,

  /// The list of IP Prefixes that need to be matched.
  final pulumi.Input<List<String>?>? ipPrefixValues,

  /// IP Prefix Type that needs to be matched.
  final pulumi.Input<String?>? prefixType,

  /// IP Address type that needs to be matched.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipGroupNames': ?ipGroupNames,
      'ipPrefixValues': ?ipPrefixValues,
      'prefixType': ?prefixType,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipGroupNames: pulumi.decodeOptionalInput(
        map['ipGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipPrefixValues: pulumi.decodeOptionalInput(
        map['ipPrefixValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefixType: pulumi.decodeOptionalInput(
        map['prefixType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
