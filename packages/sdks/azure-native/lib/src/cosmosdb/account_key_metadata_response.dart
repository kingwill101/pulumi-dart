// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The metadata related to an access key for a given database account.
class const AccountKeyMetadataResponse({
  /// Generation time in UTC of the key in ISO-8601 format. If the value is missing from the object, it means that the last key regeneration was triggered before 2022-06-18.
  required final pulumi.Input<String> generationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'generationTime': generationTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generationTime: pulumi.decodeInput(
        map['generationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
