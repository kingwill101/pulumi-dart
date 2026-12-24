// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DicomStoreStreamConfigBigqueryDestination({
  /// a fully qualified BigQuery table URI where DICOM instance metadata will be streamed.
  required final pulumi.Input<String> tableUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tableUri': tableUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tableUri: pulumi.decodeInput(map['tableUri'], pulumi.decodeString),
    );
  }
}
