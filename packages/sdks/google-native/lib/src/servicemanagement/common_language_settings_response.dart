// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Required information for every language.
class const CommonLanguageSettingsResponse({
  /// The destination where API teams want this client library to be published.
  required final pulumi.Input<List<String>> destinations,

  /// Link to automatically generated reference documentation. Example: https://cloud.google.com/nodejs/docs/reference/asset/latest
  required final pulumi.Input<String> referenceDocsUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': destinations,
      'referenceDocsUri': referenceDocsUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      referenceDocsUri: pulumi.decodeInput(
        map['referenceDocsUri'],
        pulumi.decodeString,
      ),
    );
  }
}
