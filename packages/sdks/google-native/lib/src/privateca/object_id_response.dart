// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An ObjectId specifies an object identifier (OID). These provide context and describe types in ASN.1 messages.
class const ObjectIdResponse({
  /// The parts of an OID path. The most significant parts of the path come first.
  required final pulumi.Input<List<int>> objectIdPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectIdPath': objectIdPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectIdPath: pulumi.decodeInput(
        map['objectIdPath'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
