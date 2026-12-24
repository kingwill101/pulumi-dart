// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_exchange_subscription_destination_dataset.dart';

/// {@template pulumi_bigqueryanalyticshub_data_exchange_subscription_data_exchange_subscription_args_doc}
/// The set of arguments for DataExchangeSubscription.
/// {@endtemplate}
/// {@macro pulumi_bigqueryanalyticshub_data_exchange_subscription_data_exchange_subscription_args_doc}
class const DataExchangeSubscriptionArgs({
  /// The ID of the data exchange. Must contain only Unicode letters, numbers (0-9), underscores (_). Should not use characters that require URL-escaping, or characters outside of ASCII, spaces.
  required final pulumi.Input<String> dataExchangeId,

  /// The name of the location of the Data Exchange.
  required final pulumi.Input<String> dataExchangeLocation,

  /// The ID of the Google Cloud project where the Data Exchange is located.
  required final pulumi.Input<String> dataExchangeProject,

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

  /// The geographic location where the Subscription (and its linked dataset) should reside.
  /// This is the subscriber's desired location for the created resources.
  /// See https://cloud.google.com/bigquery/docs/locations for supported locations.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Controls when the subscription is automatically refreshed by the provider.
  /// * `ON_READ`: Default value if not specified. The subscription will be refreshed every time Terraform performs a read operation (e.g., `pulumi preview`, `pulumi up`, `terraform refresh`). This ensures the state is always up-to-date.
  /// * `ON_STALE`: The subscription will only be refreshed when its reported `state` (an output-only field from the API) is `STATE_STALE` during a Terraform read operation.
  /// * `NEVER`: The provider will not automatically refresh the subscription.
  final pulumi.Input<String?>? refreshPolicy,

  /// Email of the subscriber.
  final pulumi.Input<String?>? subscriberContact,

  /// Name of the subscription to create.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataExchangeId': dataExchangeId,
      'dataExchangeLocation': dataExchangeLocation,
      'dataExchangeProject': dataExchangeProject,
      'deletionPolicy': ?deletionPolicy,
      'destinationDataset':
          ?pulumi.Input.mapOptionalInputValue<
            DataExchangeSubscriptionDestinationDataset,
            Map<String, dynamic>
          >(destinationDataset, (value) => value.toMap()),
      'location': location,
      'project': ?project,
      'refreshPolicy': ?refreshPolicy,
      'subscriberContact': ?subscriberContact,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataExchangeId: pulumi.decodeInput(
        map['dataExchangeId'],
        pulumi.decodeString,
      ),
      dataExchangeLocation: pulumi.decodeInput(
        map['dataExchangeLocation'],
        pulumi.decodeString,
      ),
      dataExchangeProject: pulumi.decodeInput(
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
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      refreshPolicy: pulumi.decodeOptionalInput(
        map['refreshPolicy'],
        pulumi.decodeString,
      ),
      subscriberContact: pulumi.decodeOptionalInput(
        map['subscriberContact'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
