// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_exchange_subscription_destination_dataset.dart';
import 'data_exchange_subscription_linked_dataset_map.dart';
import 'data_exchange_subscription_linked_resource.dart';

/// Input properties used for looking up and filtering DataExchangeSubscription resources.
class const DataExchangeSubscriptionState({
  /// Timestamp when the subscription was created.
  final pulumi.Input<String?>? creationTime,

  /// Output only. Resource name of the source Data Exchange. e.g. projects/123/locations/us/dataExchanges/456
  final pulumi.Input<String?>? dataExchange,

  /// The ID of the data exchange. Must contain only Unicode letters, numbers (0-9), underscores (_). Should not use characters that require URL-escaping, or characters outside of ASCII, spaces.
  final pulumi.Input<String?>? dataExchangeId,

  /// The name of the location of the Data Exchange.
  final pulumi.Input<String?>? dataExchangeLocation,

  /// The ID of the Google Cloud project where the Data Exchange is located.
  final pulumi.Input<String?>? dataExchangeProject,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// BigQuery destination dataset to create for the subscriber.
  /// Structure is documented below.
  final pulumi.Input<DataExchangeSubscriptionDestinationDataset?>?
  destinationDataset,

  /// Timestamp when the subscription was last modified.
  final pulumi.Input<String?>? lastModifyTime,

  /// Output only. Map of listing resource names to associated linked resource,
  /// e.g. projects/123/locations/us/dataExchanges/456/listings/789 &gt; projects/123/datasets/my_dataset
  /// For Data Exchange subscriptions, this map may contain multiple entries if the Data Exchange has multiple listings.
  /// Structure is documented below.
  final pulumi.Input<List<DataExchangeSubscriptionLinkedDatasetMap>?>?
  linkedDatasetMaps,

  /// Output only. Linked resources created in the subscription. Only contains values if state = STATE_ACTIVE.
  /// Structure is documented below.
  final pulumi.Input<List<DataExchangeSubscriptionLinkedResource>?>?
  linkedResources,

  /// The geographic location where the Subscription (and its linked dataset) should reside.
  /// This is the subscriber's desired location for the created resources.
  /// See https://cloud.google.com/bigquery/docs/locations for supported locations.
  final pulumi.Input<String?>? location,

  /// Output only. By default, false. If true, the Subscriber agreed to the email sharing mandate that is enabled for DataExchange/Listing.
  final pulumi.Input<bool?>? logLinkedDatasetQueryUserEmail,

  /// The resource name of the subscription. e.g. "projects/myproject/locations/us/subscriptions/123"
  final pulumi.Input<String?>? name,

  /// Display name of the project of this subscription.
  final pulumi.Input<String?>? organizationDisplayName,

  /// Organization of the project this subscription belongs to.
  final pulumi.Input<String?>? organizationId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Controls when the subscription is automatically refreshed by the provider.
  /// * `ON_READ`: Default value if not specified. The subscription will be refreshed every time Terraform performs a read operation (e.g., `pulumi preview`, `pulumi up`, `terraform refresh`). This ensures the state is always up-to-date.
  /// * `ON_STALE`: The subscription will only be refreshed when its reported `state` (an output-only field from the API) is `STATE_STALE` during a Terraform read operation.
  /// * `NEVER`: The provider will not automatically refresh the subscription.
  final pulumi.Input<String?>? refreshPolicy,

  /// Listing shared asset type.
  final pulumi.Input<String?>? resourceType,

  /// Current state of the subscription.
  final pulumi.Input<String?>? state,

  /// Email of the subscriber.
  final pulumi.Input<String?>? subscriberContact,

  /// Name of the subscription to create.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': ?creationTime,
      'dataExchange': ?dataExchange,
      'dataExchangeId': ?dataExchangeId,
      'dataExchangeLocation': ?dataExchangeLocation,
      'dataExchangeProject': ?dataExchangeProject,
      'deletionPolicy': ?deletionPolicy,
      'destinationDataset':
          ?pulumi.Input.mapOptionalInputValue<
            DataExchangeSubscriptionDestinationDataset,
            Map<String, dynamic>
          >(destinationDataset, (value) => value.toMap()),
      'lastModifyTime': ?lastModifyTime,
      'linkedDatasetMaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataExchangeSubscriptionLinkedDatasetMap>,
            List<Map<String, dynamic>>
          >(
            linkedDatasetMaps,
            (value) =>
                pulumi.Input.encodeList<
                  DataExchangeSubscriptionLinkedDatasetMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linkedResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataExchangeSubscriptionLinkedResource>,
            List<Map<String, dynamic>>
          >(
            linkedResources,
            (value) =>
                pulumi.Input.encodeList<
                  DataExchangeSubscriptionLinkedResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'logLinkedDatasetQueryUserEmail': ?logLinkedDatasetQueryUserEmail,
      'name': ?name,
      'organizationDisplayName': ?organizationDisplayName,
      'organizationId': ?organizationId,
      'project': ?project,
      'refreshPolicy': ?refreshPolicy,
      'resourceType': ?resourceType,
      'state': ?state,
      'subscriberContact': ?subscriberContact,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      dataExchange: pulumi.decodeOptionalInput(
        map['dataExchange'],
        pulumi.decodeString,
      ),
      dataExchangeId: pulumi.decodeOptionalInput(
        map['dataExchangeId'],
        pulumi.decodeString,
      ),
      dataExchangeLocation: pulumi.decodeOptionalInput(
        map['dataExchangeLocation'],
        pulumi.decodeString,
      ),
      dataExchangeProject: pulumi.decodeOptionalInput(
        map['dataExchangeProject'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      destinationDataset: pulumi.decodeOptionalObjectInput(
        map['destinationDataset'],
        DataExchangeSubscriptionDestinationDataset.fromMap,
      ),
      lastModifyTime: pulumi.decodeOptionalInput(
        map['lastModifyTime'],
        pulumi.decodeString,
      ),
      linkedDatasetMaps: pulumi.decodeOptionalInput(
        map['linkedDatasetMaps'],
        (value) => pulumi.decodeObjectList(
          value,
          DataExchangeSubscriptionLinkedDatasetMap.fromMap,
        ),
      ),
      linkedResources: pulumi.decodeOptionalInput(
        map['linkedResources'],
        (value) => pulumi.decodeObjectList(
          value,
          DataExchangeSubscriptionLinkedResource.fromMap,
        ),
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
      refreshPolicy: pulumi.decodeOptionalInput(
        map['refreshPolicy'],
        pulumi.decodeString,
      ),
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
