// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatasetExternalDatasetReference({
  /// The connection id that is used to access the externalSource.
  /// Format: projects/{projectId}/locations/{locationId}/connections/{connectionId}
  required final pulumi.Input<String> connection,

  /// External source that backs this dataset.
  required final pulumi.Input<String> externalSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection': connection,
      'externalSource': externalSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connection: pulumi.decodeInput(map['connection'], pulumi.decodeString),
      externalSource: pulumi.decodeInput(
        map['externalSource'],
        pulumi.decodeString,
      ),
    );
  }
}
