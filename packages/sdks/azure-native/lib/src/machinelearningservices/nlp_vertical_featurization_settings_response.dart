// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NlpVerticalFeaturizationSettingsResponse({
  /// Dataset language, useful for the text data.
  final pulumi.Input<String?>? datasetLanguage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datasetLanguage': ?datasetLanguage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetLanguage: pulumi.decodeOptionalInput(
        map['datasetLanguage'],
        pulumi.decodeString,
      ),
    );
  }
}
