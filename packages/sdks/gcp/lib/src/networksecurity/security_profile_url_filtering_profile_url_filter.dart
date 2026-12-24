// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityProfileUrlFilteringProfileUrlFilter({
  /// The action to take when the filter is applied.
  /// Possible values are: `ALLOW`, `DENY`.
  required final pulumi.Input<String> filteringAction,

  /// The priority of the filter within the URL filtering profile.
  /// Must be an integer from 0 and 2147483647, inclusive. Lower integers indicate higher priorities.
  /// The priority of a filter must be unique within a URL filtering profile.
  required final pulumi.Input<int> priority,

  /// A list of domain matcher strings that a domain name gets compared with to determine if the filter is applicable.
  /// A domain name must match with at least one of the strings in the list for a filter to be applicable.
  final pulumi.Input<List<String>?>? urls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filteringAction': filteringAction,
      'priority': priority,
      'urls': ?urls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filteringAction: pulumi.decodeInput(
        map['filteringAction'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      urls: pulumi.decodeOptionalInput(
        map['urls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
