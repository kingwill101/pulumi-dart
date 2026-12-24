// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiIndexIndexStat({
  /// (Output)
  /// The number of shards in the Index.
  final pulumi.Input<int?>? shardsCount,

  /// (Output)
  /// The number of vectors in the Index.
  final pulumi.Input<String?>? vectorsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shardsCount': ?shardsCount,
      'vectorsCount': ?vectorsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shardsCount: pulumi.decodeOptionalInput(
        map['shardsCount'],
        pulumi.decodeInt,
      ),
      vectorsCount: pulumi.decodeOptionalInput(
        map['vectorsCount'],
        pulumi.decodeString,
      ),
    );
  }
}
