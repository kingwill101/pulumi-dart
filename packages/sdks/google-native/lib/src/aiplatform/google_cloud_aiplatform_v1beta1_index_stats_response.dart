// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Stats of the Index.
class const GoogleCloudAiplatformV1beta1IndexStatsResponse({
  /// The number of shards in the Index.
  required final pulumi.Input<int> shardsCount,

  /// The number of vectors in the Index.
  required final pulumi.Input<String> vectorsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shardsCount': shardsCount,
      'vectorsCount': vectorsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shardsCount: pulumi.decodeInput(map['shardsCount'], pulumi.decodeInt),
      vectorsCount: pulumi.decodeInput(
        map['vectorsCount'],
        pulumi.decodeString,
      ),
    );
  }
}
