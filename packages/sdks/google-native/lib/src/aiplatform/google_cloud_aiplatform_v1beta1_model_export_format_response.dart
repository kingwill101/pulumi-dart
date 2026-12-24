// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents export format supported by the Model. All formats export to Google Cloud Storage.
class const GoogleCloudAiplatformV1beta1ModelExportFormatResponse({
  /// The content of this Model that may be exported.
  required final pulumi.Input<List<String>> exportableContents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exportableContents': exportableContents};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportableContents: pulumi.decodeInput(
        map['exportableContents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
