// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Instruction from a PDF file.
class const GoogleCloudDatalabelingV1beta1PdfInstruction({
  /// PDF file for the instruction. Only gcs path is allowed.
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
