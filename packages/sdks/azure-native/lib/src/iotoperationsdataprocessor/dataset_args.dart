// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_property_key.dart';
import 'extended_location.dart';

/// {@template pulumi_iotoperationsdataprocessor_dataset_args_doc}
/// The set of arguments for Dataset.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsdataprocessor_dataset_args_doc}
class const DatasetArgs({
  /// Name of dataset.
  final pulumi.Input<String?>? datasetName,

  /// Detailed description of the Dataset.
  final pulumi.Input<String?>? description,

  /// Edge location of the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// List of keys that can be used for joining on enrich.
  final pulumi.Input<Map<String, DatasetPropertyKey>?>? keys,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Path to the payload in the message. Enrich will add only the payload to the enriched message, other fields will not be kept except for in the indexes.
  final pulumi.Input<String?>? payload,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Path to an RFC3339 timestamp in the message. If no path is provided, the ingestion time of the record is used for time-based joins.
  final pulumi.Input<String?>? timestamp,

  /// Time to live for individual records.
  final pulumi.Input<String?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetName': ?datasetName,
      'description': ?description,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'instanceName': instanceName,
      'keys':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DatasetPropertyKey>,
            Map<String, Map<String, dynamic>>
          >(
            keys,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DatasetPropertyKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'payload': ?payload,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'timestamp': ?timestamp,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetName: pulumi.decodeOptionalInput(
        map['datasetName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      keys: pulumi.decodeOptionalInput(
        map['keys'],
        (value) => pulumi.decodeObjectMap(value, DatasetPropertyKey.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      payload: pulumi.decodeOptionalInput(map['payload'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timestamp: pulumi.decodeOptionalInput(
        map['timestamp'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
    );
  }
}
