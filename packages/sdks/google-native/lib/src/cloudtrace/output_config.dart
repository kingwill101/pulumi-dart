// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OutputConfig contains a destination for writing trace data.
class const OutputConfig({
  /// The destination for writing trace data. Supported formats include: "bigquery.googleapis.com/projects/[PROJECT_ID]/datasets/[DATASET]"
  final pulumi.Input<String?>? destination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destination': ?destination};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
    );
  }
}
