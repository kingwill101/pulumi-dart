import 'package:pulumi/pulumi.dart' as pulumi;

class const PageRuleActionsCacheKeyFieldsHost({
  final pulumi.Input<bool?>? resolved,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resolved': ?resolved};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resolved: pulumi.decodeOptionalInput(map['resolved'], pulumi.decodeBool),
    );
  }
}
