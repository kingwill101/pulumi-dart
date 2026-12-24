// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersRawResponseField({
  /// The name of the response header.
  required final pulumi.Input<String> name,

  /// Whether to log duplicate values of the same header.
  required final pulumi.Input<bool> preserveDuplicates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'preserveDuplicates': preserveDuplicates,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      preserveDuplicates: pulumi.decodeInput(
        map['preserveDuplicates'],
        pulumi.decodeBool,
      ),
    );
  }
}
