// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Google Cloud Storage location for the input content.
class const GcsSourceResponseTranslateV3beta1({
  /// Source data URI. For example, `gs://my_bucket/my_object`.
  required final pulumi.Input<String> inputUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'inputUri': inputUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputUri: pulumi.decodeInput(map['inputUri'], pulumi.decodeString),
    );
  }
}
