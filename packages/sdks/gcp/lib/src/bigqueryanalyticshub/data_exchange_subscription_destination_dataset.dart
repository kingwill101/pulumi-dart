// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_exchange_subscription_destination_dataset_dataset_reference.dart';

class const DataExchangeSubscriptionDestinationDataset({
  /// A reference that identifies the destination dataset.
  /// Structure is documented below.
  required final pulumi.Input<
    DataExchangeSubscriptionDestinationDatasetDatasetReference
  >
  datasetReference,

  /// A user-friendly description of the dataset.
  final pulumi.Input<String?>? description,

  /// A descriptive name for the dataset.
  final pulumi.Input<String?>? friendlyName,

  /// The labels associated with this dataset. You can use these to
  /// organize and group your datasets.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The geographic location where the dataset should reside.
  /// See https://cloud.google.com/bigquery/docs/locations for supported locations.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetReference':
          pulumi.Input.mapInputValue<
            DataExchangeSubscriptionDestinationDatasetDatasetReference,
            Map<String, dynamic>
          >(datasetReference, (value) => value.toMap()),
      'description': ?description,
      'friendlyName': ?friendlyName,
      'labels': ?labels,
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetReference: pulumi.decodeObjectInput(
        map['datasetReference'],
        DataExchangeSubscriptionDestinationDatasetDatasetReference.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
