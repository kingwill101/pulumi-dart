// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listing_subscription_destination_dataset_dataset_reference.dart';

class const ListingSubscriptionDestinationDataset({
  /// A reference that identifies the destination dataset.
  /// Structure is documented below.
  required final pulumi.Input<
    ListingSubscriptionDestinationDatasetDatasetReference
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

  /// List of regions where the subscriber wants dataset replicas.
  final pulumi.Input<List<String>?>? replicaLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetReference':
          pulumi.Input.mapInputValue<
            ListingSubscriptionDestinationDatasetDatasetReference,
            Map<String, dynamic>
          >(datasetReference, (value) => value.toMap()),
      'description': ?description,
      'friendlyName': ?friendlyName,
      'labels': ?labels,
      'location': location,
      'replicaLocations': ?replicaLocations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetReference: pulumi.decodeObjectInput(
        map['datasetReference'],
        ListingSubscriptionDestinationDatasetDatasetReference.fromMap,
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
      replicaLocations: pulumi.decodeOptionalInput(
        map['replicaLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
