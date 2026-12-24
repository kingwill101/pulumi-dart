// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInsightsDatasetConfigSourceProject({
  /// The list of project numbers to include in the DatasetConfig.
  required final pulumi.Input<List<String>> projectNumbers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectNumbers': projectNumbers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectNumbers: pulumi.decodeInput(
        map['projectNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
