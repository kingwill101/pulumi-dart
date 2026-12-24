import 'package:pulumi/pulumi.dart' as pulumi;

class const AppSpecIngressRuleMatchAuthority({
  /// Exact match.
  final pulumi.Input<String?>? exact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exact': ?exact};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeString),
    );
  }
}
