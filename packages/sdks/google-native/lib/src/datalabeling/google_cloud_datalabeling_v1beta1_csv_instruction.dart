// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deprecated: this instruction format is not supported any more. Instruction from a CSV file.
class const GoogleCloudDatalabelingV1beta1CsvInstruction({
  /// CSV file for the instruction. Only gcs path is allowed.
  final pulumi.Input<String?>? gcsFileUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gcsFileUri': ?gcsFileUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcsFileUri: pulumi.decodeOptionalInput(
        map['gcsFileUri'],
        pulumi.decodeString,
      ),
    );
  }
}
