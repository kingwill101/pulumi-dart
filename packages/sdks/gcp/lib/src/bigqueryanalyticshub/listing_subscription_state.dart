// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listing_subscription_commercial_info.dart';
import 'listing_subscription_destination_dataset.dart';
import 'listing_subscription_destination_pubsub_subscription.dart';
import 'listing_subscription_linked_dataset_map.dart';
import 'listing_subscription_linked_resource.dart';

/// Input properties used for looking up and filtering ListingSubscription resources.
class const ListingSubscriptionState({
  /// Commercial info metadata for this subscription. This is set if this is a commercial subscription i.e. if this subscription was created from subscribing to a commercial listing.
  /// Structure is documented below.
  final pulumi.Input<List<ListingSubscriptionCommercialInfo>?>? commercialInfos,

  /// Timestamp when the subscription was created.
  final pulumi.Input<String?>? creationTime,

  /// The ID of the data exchange. Must contain only Unicode letters, numbers (0-9), underscores (_). Should not use characters that require URL-escaping, or characters outside of ASCII, spaces.
  final pulumi.Input<String?>? dataExchangeId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The destination dataset for this subscription.
  /// Structure is documented below.
  final pulumi.Input<ListingSubscriptionDestinationDataset?>?
  destinationDataset,

  /// Destination Pub/Sub subscription to create for the subscriber.
  /// Structure is documented below.
  final pulumi.Input<ListingSubscriptionDestinationPubsubSubscription?>?
  destinationPubsubSubscription,

  /// Timestamp when the subscription was last modified.
  final pulumi.Input<String?>? lastModifyTime,

  /// Output only. Map of listing resource names to associated linked resource,
  /// e.g. projects/123/locations/US/dataExchanges/456/listings/789 &gt; projects/123/datasets/my_dataset
  /// Structure is documented below.
  final pulumi.Input<List<ListingSubscriptionLinkedDatasetMap>?>?
  linkedDatasetMaps,

  /// Output only. Linked resources created in the subscription. Only contains values if state = STATE_ACTIVE.
  /// Structure is documented below.
  final pulumi.Input<List<ListingSubscriptionLinkedResource>?>? linkedResources,

  /// The ID of the listing. Must contain only Unicode letters, numbers (0-9), underscores (_). Should not use characters that require URL-escaping, or characters outside of ASCII, spaces.
  final pulumi.Input<String?>? listingId,

  /// The name of the location of the data exchange. Distinct from the location of the destination data set.
  final pulumi.Input<String?>? location,

  /// Output only. By default, false. If true, the Subscriber agreed to the email sharing mandate that is enabled for Listing.
  final pulumi.Input<bool?>? logLinkedDatasetQueryUserEmail,

  /// The resource name of the subscription. e.g. "projects/myproject/locations/US/subscriptions/123"
  final pulumi.Input<String?>? name,

  /// Display name of the project of this subscription.
  final pulumi.Input<String?>? organizationDisplayName,

  /// Organization of the project this subscription belongs to.
  final pulumi.Input<String?>? organizationId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Listing shared asset type.
  final pulumi.Input<String?>? resourceType,

  /// Current state of the subscription.
  final pulumi.Input<String?>? state,

  /// Email of the subscriber.
  final pulumi.Input<String?>? subscriberContact,

  /// The subscription id used to reference the subscription.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commercialInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListingSubscriptionCommercialInfo>,
            List<Map<String, dynamic>>
          >(
            commercialInfos,
            (value) =>
                pulumi.Input.encodeList<
                  ListingSubscriptionCommercialInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'creationTime': ?creationTime,
      'dataExchangeId': ?dataExchangeId,
      'deletionPolicy': ?deletionPolicy,
      'destinationDataset':
          ?pulumi.Input.mapOptionalInputValue<
            ListingSubscriptionDestinationDataset,
            Map<String, dynamic>
          >(destinationDataset, (value) => value.toMap()),
      'destinationPubsubSubscription':
          ?pulumi.Input.mapOptionalInputValue<
            ListingSubscriptionDestinationPubsubSubscription,
            Map<String, dynamic>
          >(destinationPubsubSubscription, (value) => value.toMap()),
      'lastModifyTime': ?lastModifyTime,
      'linkedDatasetMaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListingSubscriptionLinkedDatasetMap>,
            List<Map<String, dynamic>>
          >(
            linkedDatasetMaps,
            (value) =>
                pulumi.Input.encodeList<
                  ListingSubscriptionLinkedDatasetMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linkedResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListingSubscriptionLinkedResource>,
            List<Map<String, dynamic>>
          >(
            linkedResources,
            (value) =>
                pulumi.Input.encodeList<
                  ListingSubscriptionLinkedResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'listingId': ?listingId,
      'location': ?location,
      'logLinkedDatasetQueryUserEmail': ?logLinkedDatasetQueryUserEmail,
      'name': ?name,
      'organizationDisplayName': ?organizationDisplayName,
      'organizationId': ?organizationId,
      'project': ?project,
      'resourceType': ?resourceType,
      'state': ?state,
      'subscriberContact': ?subscriberContact,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commercialInfos: pulumi.decodeOptionalInput(
        map['commercialInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          ListingSubscriptionCommercialInfo.fromMap,
        ),
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      dataExchangeId: pulumi.decodeOptionalInput(
        map['dataExchangeId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      destinationDataset: pulumi.decodeOptionalObjectInput(
        map['destinationDataset'],
        ListingSubscriptionDestinationDataset.fromMap,
      ),
      destinationPubsubSubscription: pulumi.decodeOptionalObjectInput(
        map['destinationPubsubSubscription'],
        ListingSubscriptionDestinationPubsubSubscription.fromMap,
      ),
      lastModifyTime: pulumi.decodeOptionalInput(
        map['lastModifyTime'],
        pulumi.decodeString,
      ),
      linkedDatasetMaps: pulumi.decodeOptionalInput(
        map['linkedDatasetMaps'],
        (value) => pulumi.decodeObjectList(
          value,
          ListingSubscriptionLinkedDatasetMap.fromMap,
        ),
      ),
      linkedResources: pulumi.decodeOptionalInput(
        map['linkedResources'],
        (value) => pulumi.decodeObjectList(
          value,
          ListingSubscriptionLinkedResource.fromMap,
        ),
      ),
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
      organizationDisplayName: pulumi.decodeOptionalInput(
        map['organizationDisplayName'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subscriberContact: pulumi.decodeOptionalInput(
        map['subscriberContact'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
