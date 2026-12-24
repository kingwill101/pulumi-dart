// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ShardInfo describes the shard selector that was applied to produce a list response. Its presence on a list response indicates the list is a filtered subset.
class const ShardInfoPatch({
  /// selector is the shard selector string from the request, echoed back so clients can verify which shard they received and merge responses from multiple shards.
  final pulumi.Input<String?>? selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'selector': ?selector};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
    );
  }
}
