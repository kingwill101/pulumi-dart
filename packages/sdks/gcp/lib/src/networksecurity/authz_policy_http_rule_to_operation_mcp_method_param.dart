// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthzPolicyHttpRuleToOperationMcpMethodParam({
  /// A substring match on the MCP method parameter name.
  final pulumi.Input<String?>? contains,

  /// An exact match on the MCP method parameter name.
  final pulumi.Input<String?>? exact,

  /// Specifies that the string match should be case insensitive.
  final pulumi.Input<bool?>? ignoreCase,

  /// A prefix match on the MCP method parameter name.
  final pulumi.Input<String?>? prefix,

  /// A suffix match on the MCP method parameter name.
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
