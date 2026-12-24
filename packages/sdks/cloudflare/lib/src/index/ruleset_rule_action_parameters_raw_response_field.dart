// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersRawResponseField({
  /// The name of the response header.
  required final pulumi.Input<String> name,

  /// Whether to log duplicate values of the same header.
  final pulumi.Input<bool?>? preserveDuplicates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'preserveDuplicates': ?preserveDuplicates,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      preserveDuplicates: pulumi.decodeOptionalInput(
        map['preserveDuplicates'],
        pulumi.decodeBool,
      ),
    );
  }
}
