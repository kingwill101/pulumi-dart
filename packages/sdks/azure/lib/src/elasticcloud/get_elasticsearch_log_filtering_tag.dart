// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetElasticsearchLogFilteringTag({
  /// The type of action which is taken when the Tag matches the `name` and `value`.
  required final pulumi.Input<String> action,

  /// The name of the Elasticsearch resource.
  required final pulumi.Input<String> name,

  /// The value of the Tag which should be filtered.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'name': name, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
