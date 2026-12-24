// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of a metadata export operation.
class const MetadataExportResponseMetastoreV1alpha({
  /// The type of the database dump.
  required final pulumi.Input<String> databaseDumpType,

  /// A Cloud Storage URI of a folder that metadata are exported to, in the form of gs:////, where is automatically generated.
  required final pulumi.Input<String> destinationGcsUri,

  /// The time when the export ended.
  required final pulumi.Input<String> endTime,

  /// The time when the export started.
  required final pulumi.Input<String> startTime,

  /// The current state of the export.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseDumpType': databaseDumpType,
      'destinationGcsUri': destinationGcsUri,
      'endTime': endTime,
      'startTime': startTime,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseDumpType: pulumi.decodeInput(
        map['databaseDumpType'],
        pulumi.decodeString,
      ),
      destinationGcsUri: pulumi.decodeInput(
        map['destinationGcsUri'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
