// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the access mechanism of the data within its storage location.
class const GoogleCloudDataplexV1StorageAccessResponse({
  /// Describes the read access mechanism of the data. Not user settable.
  required final pulumi.Input<String> read,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'read': read};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(read: pulumi.decodeInput(map['read'], pulumi.decodeString));
  }
}
