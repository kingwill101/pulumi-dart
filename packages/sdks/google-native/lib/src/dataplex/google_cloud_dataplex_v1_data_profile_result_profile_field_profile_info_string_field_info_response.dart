// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The profile information for a string type field.
class const GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoStringFieldInfoResponse({
  /// Average length of non-null values in the scanned data.
  required final pulumi.Input<double> averageLength,

  /// Maximum length of non-null values in the scanned data.
  required final pulumi.Input<String> maxLength,

  /// Minimum length of non-null values in the scanned data.
  required final pulumi.Input<String> minLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'averageLength': averageLength,
      'maxLength': maxLength,
      'minLength': minLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      averageLength: pulumi.decodeInput(
        map['averageLength'],
        pulumi.decodeNumber,
      ),
      maxLength: pulumi.decodeInput(map['maxLength'], pulumi.decodeString),
      minLength: pulumi.decodeInput(map['minLength'], pulumi.decodeString),
    );
  }
}
