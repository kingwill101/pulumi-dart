// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersCacheKeyCustomKeyQueryStringInclude({
  /// Whether to include all query string parameters in the cache key.
  final pulumi.Input<bool?>? all,

  /// A list of query string parameters to include in the cache key.
  final pulumi.Input<List<String>?>? lists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'all': ?all, 'lists': ?lists};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeOptionalInput(map['all'], pulumi.decodeBool),
      lists: pulumi.decodeOptionalInput(
        map['lists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
