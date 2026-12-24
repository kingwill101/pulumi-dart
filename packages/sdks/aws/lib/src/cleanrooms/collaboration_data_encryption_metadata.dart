// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CollaborationDataEncryptionMetadata({
  /// Whether encrypted tables can contain cleartext data. This is a boolean field.
  required final pulumi.Input<bool> allowClearText,

  /// Whether Fingerprint columns can contain duplicate entries. This is a boolean field.
  required final pulumi.Input<bool> allowDuplicates,

  /// Whether Fingerprint columns can be joined on any other Fingerprint column with a different name. This is a boolean field.
  required final pulumi.Input<bool> allowJoinsOnColumnsWithDifferentNames,

  /// Whether NULL values are to be copied as NULL to encrypted tables (true) or cryptographically processed (false).
  required final pulumi.Input<bool> preserveNulls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowClearText': allowClearText,
      'allowDuplicates': allowDuplicates,
      'allowJoinsOnColumnsWithDifferentNames':
          allowJoinsOnColumnsWithDifferentNames,
      'preserveNulls': preserveNulls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowClearText: pulumi.decodeInput(
        map['allowClearText'],
        pulumi.decodeBool,
      ),
      allowDuplicates: pulumi.decodeInput(
        map['allowDuplicates'],
        pulumi.decodeBool,
      ),
      allowJoinsOnColumnsWithDifferentNames: pulumi.decodeInput(
        map['allowJoinsOnColumnsWithDifferentNames'],
        pulumi.decodeBool,
      ),
      preserveNulls: pulumi.decodeInput(
        map['preserveNulls'],
        pulumi.decodeBool,
      ),
    );
  }
}
