// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInsightsDatasetConfigSourceFolder({
  /// The list of folder numbers to include in the DatasetConfig.
  required final pulumi.Input<List<String>> folderNumbers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'folderNumbers': folderNumbers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderNumbers: pulumi.decodeInput(
        map['folderNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
