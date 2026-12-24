// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_query_iodetails.dart';
import 'big_table_iodetails.dart';
import 'datastore_iodetails.dart';
import 'file_iodetails.dart';
import 'pub_sub_iodetails.dart';
import 'sdk_version.dart';
import 'spanner_iodetails.dart';

/// Metadata available primarily for filtering jobs. Will be included in the ListJob response and Job SUMMARY view.
class const JobMetadata({
  /// Identification of a Cloud Bigtable source used in the Dataflow job.
  final pulumi.Input<List<BigTableIODetails>?>? bigTableDetails,

  /// Identification of a BigQuery source used in the Dataflow job.
  final pulumi.Input<List<BigQueryIODetails>?>? bigqueryDetails,

  /// Identification of a Datastore source used in the Dataflow job.
  final pulumi.Input<List<DatastoreIODetails>?>? datastoreDetails,

  /// Identification of a File source used in the Dataflow job.
  final pulumi.Input<List<FileIODetails>?>? fileDetails,

  /// Identification of a Pub/Sub source used in the Dataflow job.
  final pulumi.Input<List<PubSubIODetails>?>? pubsubDetails,

  /// The SDK version used to run the job.
  final pulumi.Input<SdkVersion?>? sdkVersion,

  /// Identification of a Spanner source used in the Dataflow job.
  final pulumi.Input<List<SpannerIODetails>?>? spannerDetails,

  /// List of display properties to help UI filter jobs.
  final pulumi.Input<Map<String, String>?>? userDisplayProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigTableDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<BigTableIODetails>,
            List<Map<String, dynamic>>
          >(
            bigTableDetails,
            (value) =>
                pulumi.Input.encodeList<
                  BigTableIODetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bigqueryDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<BigQueryIODetails>,
            List<Map<String, dynamic>>
          >(
            bigqueryDetails,
            (value) =>
                pulumi.Input.encodeList<
                  BigQueryIODetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'datastoreDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatastoreIODetails>,
            List<Map<String, dynamic>>
          >(
            datastoreDetails,
            (value) =>
                pulumi.Input.encodeList<
                  DatastoreIODetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileIODetails>,
            List<Map<String, dynamic>>
          >(
            fileDetails,
            (value) =>
                pulumi.Input.encodeList<FileIODetails, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'pubsubDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<PubSubIODetails>,
            List<Map<String, dynamic>>
          >(
            pubsubDetails,
            (value) =>
                pulumi.Input.encodeList<PubSubIODetails, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sdkVersion':
          ?pulumi.Input.mapOptionalInputValue<SdkVersion, Map<String, dynamic>>(
            sdkVersion,
            (value) => value.toMap(),
          ),
      'spannerDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpannerIODetails>,
            List<Map<String, dynamic>>
          >(
            spannerDetails,
            (value) =>
                pulumi.Input.encodeList<SpannerIODetails, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'userDisplayProperties': ?userDisplayProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigTableDetails: pulumi.decodeOptionalInput(
        map['bigTableDetails'],
        (value) => pulumi.decodeObjectList(value, BigTableIODetails.fromMap),
      ),
      bigqueryDetails: pulumi.decodeOptionalInput(
        map['bigqueryDetails'],
        (value) => pulumi.decodeObjectList(value, BigQueryIODetails.fromMap),
      ),
      datastoreDetails: pulumi.decodeOptionalInput(
        map['datastoreDetails'],
        (value) => pulumi.decodeObjectList(value, DatastoreIODetails.fromMap),
      ),
      fileDetails: pulumi.decodeOptionalInput(
        map['fileDetails'],
        (value) => pulumi.decodeObjectList(value, FileIODetails.fromMap),
      ),
      pubsubDetails: pulumi.decodeOptionalInput(
        map['pubsubDetails'],
        (value) => pulumi.decodeObjectList(value, PubSubIODetails.fromMap),
      ),
      sdkVersion: pulumi.decodeOptionalObjectInput(
        map['sdkVersion'],
        SdkVersion.fromMap,
      ),
      spannerDetails: pulumi.decodeOptionalInput(
        map['spannerDetails'],
        (value) => pulumi.decodeObjectList(value, SpannerIODetails.fromMap),
      ),
      userDisplayProperties: pulumi.decodeOptionalInput(
        map['userDisplayProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
