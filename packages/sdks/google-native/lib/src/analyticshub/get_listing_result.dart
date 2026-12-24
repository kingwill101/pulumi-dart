// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_query_dataset_source_response.dart';
import 'data_provider_response.dart';
import 'publisher_response.dart';
import 'restricted_export_config_response.dart';

/// Result data returned by getListing.
class const GetListingResult({
  /// Shared dataset i.e. BigQuery dataset source.
  final BigQueryDatasetSourceResponse? bigqueryDataset,

  /// Optional. Categories of the listing. Up to two categories are allowed.
  final List<String>? categories,

  /// Optional. Details of the data provider who owns the source data.
  final DataProviderResponse? dataProvider,

  /// Optional. Short description of the listing. The description must not contain Unicode non-characters and C0 and C1 control codes except tabs (HT), new lines (LF), carriage returns (CR), and page breaks (FF). Default value is an empty string. Max length: 2000 bytes.
  final String? description,

  /// Human-readable display name of the listing. The display name must contain only Unicode letters, numbers (0-9), underscores (_), dashes (-), spaces ( ), ampersands (&) and can't start or end with spaces. Default value is an empty string. Max length: 63 bytes.
  final String? displayName,

  /// Optional. Documentation describing the listing.
  final String? documentation,

  /// Optional. Base64 encoded image representing the listing. Max Size: 3.0MiB Expected image dimensions are 512x512 pixels, however the API only performs validation on size of the encoded data. Note: For byte fields, the contents of the field are base64-encoded (which increases the size of the data by 33-36%) when using JSON on the wire.
  final String? icon,

  /// The resource name of the listing. e.g. `projects/myproject/locations/US/dataExchanges/123/listings/456`
  final String? name,

  /// Optional. Email or URL of the primary point of contact of the listing. Max Length: 1000 bytes.
  final String? primaryContact,

  /// Optional. Details of the publisher who owns the listing and who can share the source data.
  final PublisherResponse? publisher,

  /// Optional. Email or URL of the request access of the listing. Subscribers can use this reference to request access. Max Length: 1000 bytes.
  final String? requestAccess,

  /// Optional. If set, restricted export configuration will be propagated and enforced on the linked dataset.
  final RestrictedExportConfigResponse? restrictedExportConfig,

  /// Current state of the listing.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDataset': ?bigqueryDataset?.toMap(),
      'categories': ?categories,
      'dataProvider': ?dataProvider?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'documentation': ?documentation,
      'icon': ?icon,
      'name': ?name,
      'primaryContact': ?primaryContact,
      'publisher': ?publisher?.toMap(),
      'requestAccess': ?requestAccess,
      'restrictedExportConfig': ?restrictedExportConfig?.toMap(),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDataset: pulumi.decodeNullableObject(
        map['bigqueryDataset'],
        BigQueryDatasetSourceResponse.fromMap,
      ),
      categories: pulumi.decodeOptional(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataProvider: pulumi.decodeNullableObject(
        map['dataProvider'],
        DataProviderResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      documentation: pulumi.decodeOptional(
        map['documentation'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptional(map['icon'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryContact: pulumi.decodeOptional(
        map['primaryContact'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeNullableObject(
        map['publisher'],
        PublisherResponse.fromMap,
      ),
      requestAccess: pulumi.decodeOptional(
        map['requestAccess'],
        pulumi.decodeString,
      ),
      restrictedExportConfig: pulumi.decodeNullableObject(
        map['restrictedExportConfig'],
        RestrictedExportConfigResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
