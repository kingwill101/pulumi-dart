// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthzPolicyNetworkRuleFromNotSourceResourceIamServiceAccount({
  /// The input string must have the substring specified here. Note: empty contains match is not allowed, please use regex instead.
  /// Examples:
  /// * abc matches the value xyz.abc.def
  final pulumi.Input<String?>? contains,

  /// The input string must match exactly the string specified here.
  /// Examples:
  /// * abc only matches the value abc.
  final pulumi.Input<String?>? exact,

  /// If true, indicates the exact/prefix/suffix/contains matching should be case insensitive. For example, the matcher data will match both input string Data and data if set to true.
  final pulumi.Input<bool?>? ignoreCase,

  /// The input string must have the prefix specified here. Note: empty prefix is not allowed, please use regex instead.
  /// Examples:
  /// * abc matches the value abc.xyz
  final pulumi.Input<String?>? prefix,

  /// The input string must have the suffix specified here. Note: empty prefix is not allowed, please use regex instead.
  /// Examples:
  /// * abc matches the value xyz.abc
  final pulumi.Input<String?>? suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contains': ?contains,
      'exact': ?exact,
      'ignoreCase': ?ignoreCase,
      'prefix': ?prefix,
      'suffix': ?suffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contains: pulumi.decodeOptionalInput(
        map['contains'],
        pulumi.decodeString,
      ),
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeString),
      ignoreCase: pulumi.decodeOptionalInput(
        map['ignoreCase'],
        pulumi.decodeBool,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      suffix: pulumi.decodeOptionalInput(map['suffix'], pulumi.decodeString),
    );
  }
}
