// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listing_subscription_destination_dataset.dart';
import 'listing_subscription_destination_pubsub_subscription.dart';

/// {@template pulumi_bigqueryanalyticshub_listing_subscription_listing_subscription_args_doc}
/// The set of arguments for ListingSubscription.
/// {@endtemplate}
/// {@macro pulumi_bigqueryanalyticshub_listing_subscription_listing_subscription_args_doc}
class const ListingSubscriptionArgs({
  /// The ID of the data exchange. Must contain only Unicode letters, numbers (0-9), underscores (_). Should not use characters that require URL-escaping, or characters outside of ASCII, spaces.
  required final pulumi.Input<String> dataExchangeId,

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

  /// The ID of the listing. Must contain only Unicode letters, numbers (0-9), underscores (_). Should not use characters that require URL-escaping, or characters outside of ASCII, spaces.
  required final pulumi.Input<String> listingId,

  /// The name of the location of the data exchange. Distinct from the location of the destination data set.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataExchangeId': dataExchangeId,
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
      'listingId': listingId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataExchangeId: pulumi.decodeInput(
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
      listingId: pulumi.decodeInput(map['listingId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
