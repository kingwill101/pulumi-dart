// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallRulesResultFilter({
  /// When true, indicates that the firewall rule was deleted.
  required final pulumi.Input<bool> deleted,

  /// An informative summary of the filter.
  required final pulumi.Input<String> description,

  /// The filter expression. For more information, refer to [Expressions](https://developers.cloudflare.com/ruleset-engine/rules-language/expressions/).
  required final pulumi.Input<String> expression,

  /// The unique identifier of the filter.
  required final pulumi.Input<String> id,

  /// When true, indicates that the filter is currently paused.
  required final pulumi.Input<bool> paused,

  /// A short reference tag. Allows you to select related filters.
  required final pulumi.Input<String> ref,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleted': deleted,
      'description': description,
      'expression': expression,
      'id': id,
      'paused': paused,
      'ref': ref,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleted: pulumi.decodeInput(map['deleted'], pulumi.decodeBool),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      paused: pulumi.decodeInput(map['paused'], pulumi.decodeBool),
      ref: pulumi.decodeInput(map['ref'], pulumi.decodeString),
    );
  }
}
