// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersCacheKeyCustomKeyQueryStringExclude({
  /// Whether to exclude all query string parameters from the cache key.
  required final pulumi.Input<bool> all,

  /// A list of query string parameters to exclude from the cache key.
  required final pulumi.Input<List<String>> lists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'all': all, 'lists': lists};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeInput(map['all'], pulumi.decodeBool),
      lists: pulumi.decodeInput(
        map['lists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
