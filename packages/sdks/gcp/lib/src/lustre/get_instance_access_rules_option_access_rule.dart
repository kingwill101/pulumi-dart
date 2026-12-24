// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceAccessRulesOptionAccessRule({
  /// The IP address ranges to which to apply this access rule. Accepts
  /// non-overlapping CIDR ranges (e.g., '192.168.1.0/24') and IP addresses
  /// (e.g., '192.168.1.0').
  required final pulumi.Input<List<String>> ipAddressRanges,

  /// The name of the access rule policy group.
  /// Must be 16 characters or less and include only alphanumeric characters
  /// or '_'.
  required final pulumi.Input<String> name,

  /// Squash mode for the access rule.
  /// Possible values:
  /// NO_SQUASH
  /// ROOT_SQUASH
  required final pulumi.Input<String> squashMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddressRanges': ipAddressRanges,
      'name': name,
      'squashMode': squashMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddressRanges: pulumi.decodeInput(
        map['ipAddressRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      squashMode: pulumi.decodeInput(map['squashMode'], pulumi.decodeString),
    );
  }
}
