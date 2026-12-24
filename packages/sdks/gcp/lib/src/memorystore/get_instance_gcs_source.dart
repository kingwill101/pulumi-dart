// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceGcsSource({
  /// URIs of the GCS objects to import.
  /// Example: gs://bucket1/object1, gs://bucket2/folder2/object2
  required final pulumi.Input<List<String>> uris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uris': uris};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uris: pulumi.decodeInput(
        map['uris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
