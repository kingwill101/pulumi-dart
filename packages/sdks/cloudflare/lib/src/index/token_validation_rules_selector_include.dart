import 'package:pulumi/pulumi.dart' as pulumi;

class const TokenValidationRulesSelectorInclude({
  /// Included hostnames.
  final pulumi.Input<List<String>?>? hosts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hosts': ?hosts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
