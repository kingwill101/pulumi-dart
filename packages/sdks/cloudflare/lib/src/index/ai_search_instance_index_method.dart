// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiSearchInstanceIndexMethod({
  /// Enable keyword (BM25) storage backend.
  final pulumi.Input<bool?>? keyword,

  /// Enable vector (embedding) storage backend.
  final pulumi.Input<bool?>? vector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyword': ?keyword, 'vector': ?vector};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyword: pulumi.decodeOptionalInput(map['keyword'], pulumi.decodeBool),
      vector: pulumi.decodeOptionalInput(map['vector'], pulumi.decodeBool),
    );
  }
}
