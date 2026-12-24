// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listing_bigquery_dataset.dart';
import 'listing_commercial_info.dart';
import 'listing_data_provider.dart';
import 'listing_publisher.dart';
import 'listing_pubsub_topic.dart';
import 'listing_restricted_export_config.dart';

/// Input properties used for looking up and filtering Listing resources.
class const ListingState({
  /// If true, the listing is only available to get the resource metadata. Listing is non subscribable.
  final pulumi.Input<bool?>? allowOnlyMetadataSharing,

  /// Shared dataset i.e. BigQuery dataset source.
  /// Structure is documented below.
  final pulumi.Input<ListingBigqueryDataset?>? bigqueryDataset,

  /// Categories of the listing. Up to two categories are allowed.
  final pulumi.Input<List<String>?>? categories,

  /// Commercial info contains the information about the commercial data products associated with the listing.
  /// Structure is documented below.
  final pulumi.Input<List<ListingCommercialInfo>?>? commercialInfos,

  /// The ID of the data exchange. Must contain only Unicode letters, numbers (0-9), underscores (_). Should not use characters that require URL-escaping, or characters outside of ASCII, spaces.
  final pulumi.Input<String?>? dataExchangeId,

  /// Details of the data provider who owns the source data.
  /// Structure is documented below.
  final pulumi.Input<ListingDataProvider?>? dataProvider,

  /// If the listing is commercial then this field must be set to true, otherwise a failure is thrown. This acts as a safety guard to avoid deleting commercial listings accidentally.
  final pulumi.Input<bool?>? deleteCommercial,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Short description of the listing. The description must not contain Unicode non-characters and C0 and C1 control codes except tabs (HT), new lines (LF), carriage returns (CR), and page breaks (FF).
  final pulumi.Input<String?>? description,

  /// Specifies the type of discovery on the discovery page. Cannot be set for a restricted listing. Note that this does not control the visibility of the exchange/listing which is defined by IAM permission.
  /// Possible values are: `DISCOVERY_TYPE_PRIVATE`, `DISCOVERY_TYPE_PUBLIC`.
  final pulumi.Input<String?>? discoveryType,

  /// Human-readable display name of the listing. The display name must contain only Unicode letters, numbers (0-9), underscores (_), dashes (-), spaces ( ), ampersands (&) and can't start or end with spaces.
  final pulumi.Input<String?>? displayName,

  /// Documentation describing the listing.
  final pulumi.Input<String?>? documentation,

  /// Base64 encoded image representing the listing.
  final pulumi.Input<String?>? icon,

  /// The ID of the listing. Must contain only Unicode letters, numbers (0-9), underscores (_). Should not use characters that require URL-escaping, or characters outside of ASCII, spaces.
  final pulumi.Input<String?>? listingId,

  /// The name of the location this data exchange listing.
  final pulumi.Input<String?>? location,

  /// If true, subscriber email logging is enabled and all queries on the linked dataset will log the email address of the querying user. Once enabled, this setting cannot be turned off.
  final pulumi.Input<bool?>? logLinkedDatasetQueryUserEmail,

  /// The resource name of the listing. e.g. "projects/myproject/locations/US/dataExchanges/123/listings/456"
  final pulumi.Input<String?>? name,

  /// Email or URL of the primary point of contact of the listing.
  final pulumi.Input<String?>? primaryContact,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Details of the publisher who owns the listing and who can share the source data.
  /// Structure is documented below.
  final pulumi.Input<ListingPublisher?>? publisher,

  /// Pub/Sub topic source.
  /// Structure is documented below.
  final pulumi.Input<ListingPubsubTopic?>? pubsubTopic,

  /// Email or URL of the request access of the listing. Subscribers can use this reference to request access.
  final pulumi.Input<String?>? requestAccess,

  /// If set, restricted export configuration will be propagated and enforced on the linked dataset.
  /// Structure is documented below.
  final pulumi.Input<ListingRestrictedExportConfig?>? restrictedExportConfig,

  /// Current state of the listing.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowOnlyMetadataSharing': ?allowOnlyMetadataSharing,
      'bigqueryDataset':
          ?pulumi.Input.mapOptionalInputValue<
            ListingBigqueryDataset,
            Map<String, dynamic>
          >(bigqueryDataset, (value) => value.toMap()),
      'categories': ?categories,
      'commercialInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListingCommercialInfo>,
            List<Map<String, dynamic>>
          >(
            commercialInfos,
            (value) =>
                pulumi.Input.encodeList<
                  ListingCommercialInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataExchangeId': ?dataExchangeId,
      'dataProvider':
          ?pulumi.Input.mapOptionalInputValue<
            ListingDataProvider,
            Map<String, dynamic>
          >(dataProvider, (value) => value.toMap()),
      'deleteCommercial': ?deleteCommercial,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'discoveryType': ?discoveryType,
      'displayName': ?displayName,
      'documentation': ?documentation,
      'icon': ?icon,
      'listingId': ?listingId,
      'location': ?location,
      'logLinkedDatasetQueryUserEmail': ?logLinkedDatasetQueryUserEmail,
      'name': ?name,
      'primaryContact': ?primaryContact,
      'project': ?project,
      'publisher':
          ?pulumi.Input.mapOptionalInputValue<
            ListingPublisher,
            Map<String, dynamic>
          >(publisher, (value) => value.toMap()),
      'pubsubTopic':
          ?pulumi.Input.mapOptionalInputValue<
            ListingPubsubTopic,
            Map<String, dynamic>
          >(pubsubTopic, (value) => value.toMap()),
      'requestAccess': ?requestAccess,
      'restrictedExportConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ListingRestrictedExportConfig,
            Map<String, dynamic>
          >(restrictedExportConfig, (value) => value.toMap()),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowOnlyMetadataSharing: pulumi.decodeOptionalInput(
        map['allowOnlyMetadataSharing'],
        pulumi.decodeBool,
      ),
      bigqueryDataset: pulumi.decodeOptionalObjectInput(
        map['bigqueryDataset'],
        ListingBigqueryDataset.fromMap,
      ),
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commercialInfos: pulumi.decodeOptionalInput(
        map['commercialInfos'],
        (value) =>
            pulumi.decodeObjectList(value, ListingCommercialInfo.fromMap),
      ),
      dataExchangeId: pulumi.decodeOptionalInput(
        map['dataExchangeId'],
        pulumi.decodeString,
      ),
      dataProvider: pulumi.decodeOptionalObjectInput(
        map['dataProvider'],
        ListingDataProvider.fromMap,
      ),
      deleteCommercial: pulumi.decodeOptionalInput(
        map['deleteCommercial'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      discoveryType: pulumi.decodeOptionalInput(
        map['discoveryType'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      documentation: pulumi.decodeOptionalInput(
        map['documentation'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptionalInput(map['icon'], pulumi.decodeString),
      listingId: pulumi.decodeOptionalInput(
        map['listingId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logLinkedDatasetQueryUserEmail: pulumi.decodeOptionalInput(
        map['logLinkedDatasetQueryUserEmail'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryContact: pulumi.decodeOptionalInput(
        map['primaryContact'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalObjectInput(
        map['publisher'],
        ListingPublisher.fromMap,
      ),
      pubsubTopic: pulumi.decodeOptionalObjectInput(
        map['pubsubTopic'],
        ListingPubsubTopic.fromMap,
      ),
      requestAccess: pulumi.decodeOptionalInput(
        map['requestAccess'],
        pulumi.decodeString,
      ),
      restrictedExportConfig: pulumi.decodeOptionalObjectInput(
        map['restrictedExportConfig'],
        ListingRestrictedExportConfig.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
