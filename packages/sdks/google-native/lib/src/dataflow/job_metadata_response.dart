// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_query_iodetails_response.dart';
import 'big_table_iodetails_response.dart';
import 'datastore_iodetails_response.dart';
import 'file_iodetails_response.dart';
import 'pub_sub_iodetails_response.dart';
import 'sdk_version_response.dart';
import 'spanner_iodetails_response.dart';

/// Metadata available primarily for filtering jobs. Will be included in the ListJob response and Job SUMMARY view.
class const JobMetadataResponse({
  /// Identification of a Cloud Bigtable source used in the Dataflow job.
  required final pulumi.Input<List<BigTableIODetailsResponse>> bigTableDetails,

  /// Identification of a BigQuery source used in the Dataflow job.
  required final pulumi.Input<List<BigQueryIODetailsResponse>> bigqueryDetails,

  /// Identification of a Datastore source used in the Dataflow job.
  required final pulumi.Input<List<DatastoreIODetailsResponse>>
  datastoreDetails,

  /// Identification of a File source used in the Dataflow job.
  required final pulumi.Input<List<FileIODetailsResponse>> fileDetails,

  /// Identification of a Pub/Sub source used in the Dataflow job.
  required final pulumi.Input<List<PubSubIODetailsResponse>> pubsubDetails,

  /// The SDK version used to run the job.
  required final pulumi.Input<SdkVersionResponse> sdkVersion,

  /// Identification of a Spanner source used in the Dataflow job.
  required final pulumi.Input<List<SpannerIODetailsResponse>> spannerDetails,

  /// List of display properties to help UI filter jobs.
  required final pulumi.Input<Map<String, String>> userDisplayProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigTableDetails':
          pulumi.Input.mapInputValue<
            List<BigTableIODetailsResponse>,
            List<Map<String, dynamic>>
          >(
            bigTableDetails,
            (value) =>
                pulumi.Input.encodeList<
                  BigTableIODetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bigqueryDetails':
          pulumi.Input.mapInputValue<
            List<BigQueryIODetailsResponse>,
            List<Map<String, dynamic>>
          >(
            bigqueryDetails,
            (value) =>
                pulumi.Input.encodeList<
                  BigQueryIODetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'datastoreDetails':
          pulumi.Input.mapInputValue<
            List<DatastoreIODetailsResponse>,
            List<Map<String, dynamic>>
          >(
            datastoreDetails,
            (value) =>
                pulumi.Input.encodeList<
                  DatastoreIODetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileDetails':
          pulumi.Input.mapInputValue<
            List<FileIODetailsResponse>,
            List<Map<String, dynamic>>
          >(
            fileDetails,
            (value) =>
                pulumi.Input.encodeList<
                  FileIODetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pubsubDetails':
          pulumi.Input.mapInputValue<
            List<PubSubIODetailsResponse>,
            List<Map<String, dynamic>>
          >(
            pubsubDetails,
            (value) =>
                pulumi.Input.encodeList<
                  PubSubIODetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sdkVersion':
          pulumi.Input.mapInputValue<SdkVersionResponse, Map<String, dynamic>>(
            sdkVersion,
            (value) => value.toMap(),
          ),
      'spannerDetails':
          pulumi.Input.mapInputValue<
            List<SpannerIODetailsResponse>,
            List<Map<String, dynamic>>
          >(
            spannerDetails,
            (value) =>
                pulumi.Input.encodeList<
                  SpannerIODetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userDisplayProperties': userDisplayProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigTableDetails: pulumi.decodeInput(
        map['bigTableDetails'],
        (value) =>
            pulumi.decodeObjectList(value, BigTableIODetailsResponse.fromMap),
      ),
      bigqueryDetails: pulumi.decodeInput(
        map['bigqueryDetails'],
        (value) =>
            pulumi.decodeObjectList(value, BigQueryIODetailsResponse.fromMap),
      ),
      datastoreDetails: pulumi.decodeInput(
        map['datastoreDetails'],
        (value) =>
            pulumi.decodeObjectList(value, DatastoreIODetailsResponse.fromMap),
      ),
      fileDetails: pulumi.decodeInput(
        map['fileDetails'],
        (value) =>
            pulumi.decodeObjectList(value, FileIODetailsResponse.fromMap),
      ),
      pubsubDetails: pulumi.decodeInput(
        map['pubsubDetails'],
        (value) =>
            pulumi.decodeObjectList(value, PubSubIODetailsResponse.fromMap),
      ),
      sdkVersion: pulumi.decodeObjectInput(
        map['sdkVersion'],
        SdkVersionResponse.fromMap,
      ),
      spannerDetails: pulumi.decodeInput(
        map['spannerDetails'],
        (value) =>
            pulumi.decodeObjectList(value, SpannerIODetailsResponse.fromMap),
      ),
      userDisplayProperties: pulumi.decodeInput(
        map['userDisplayProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
