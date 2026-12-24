// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Flocker volume mounted by the Flocker agent. One and only one of datasetName and datasetUUID should be set. Flocker volumes do not support ownership management or SELinux relabeling.
class const FlockerVolumeSourcePatch({
  /// datasetName is Name of the dataset stored as metadata -&gt; name on the dataset for Flocker should be considered as deprecated
  final pulumi.Input<String?>? datasetName,

  /// datasetUUID is the UUID of the dataset. This is unique identifier of a Flocker dataset
  final pulumi.Input<String?>? datasetUUID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetName': ?datasetName,
      'datasetUUID': ?datasetUUID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetName: pulumi.decodeOptionalInput(
        map['datasetName'],
        pulumi.decodeString,
      ),
      datasetUUID: pulumi.decodeOptionalInput(
        map['datasetUUID'],
        pulumi.decodeString,
      ),
    );
  }
}
