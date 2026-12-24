// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchInstanceIndexMethod({
  /// Enable keyword (BM25) storage backend.
  required final pulumi.Input<bool> keyword,

  /// Enable vector (embedding) storage backend.
  required final pulumi.Input<bool> vector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyword': keyword, 'vector': vector};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyword: pulumi.decodeInput(map['keyword'], pulumi.decodeBool),
      vector: pulumi.decodeInput(map['vector'], pulumi.decodeBool),
    );
  }
}
