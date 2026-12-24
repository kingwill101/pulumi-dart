// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthzPolicyNetworkRuleFromNotSourceResourceTagValueIdSet({
  /// A list of resource tag value permanent IDs to match against the resource manager tags value associated with the source VM of a request. The match follows AND semantics which means all the ids must match.
  /// Limited to 5 matches.
  final pulumi.Input<List<String>?>? ids,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ids': ?ids};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ids: pulumi.decodeOptionalInput(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
