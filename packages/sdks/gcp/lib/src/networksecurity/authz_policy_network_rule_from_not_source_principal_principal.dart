// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthzPolicyNetworkRuleFromNotSourcePrincipalPrincipal({
  /// The input string must match exactly the string specified here.
  /// Examples:
  /// * abc only matches the value abc.
  final pulumi.Input<String?>? exact,

  /// If true, indicates the exact/prefix/suffix/contains matching should be case insensitive. For example, the matcher data will match both input string Data and data if set to true.
  final pulumi.Input<bool?>? ignoreCase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exact': ?exact, 'ignoreCase': ?ignoreCase};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeString),
      ignoreCase: pulumi.decodeOptionalInput(
        map['ignoreCase'],
        pulumi.decodeBool,
      ),
    );
  }
}
