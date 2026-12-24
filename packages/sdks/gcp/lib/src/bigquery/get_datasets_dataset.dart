// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatasetsDataset({
  /// The id of the dataset.
  required final pulumi.Input<String> datasetId,

  /// The friendly name of the dataset.
  required final pulumi.Input<String> friendlyName,

  /// User-provided dataset labels, in key/value pairs.
  required final pulumi.Input<Map<String, String>> labels,

  /// The geographic location of the dataset.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'friendlyName': friendlyName,
      'labels': labels,
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      friendlyName: pulumi.decodeInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
