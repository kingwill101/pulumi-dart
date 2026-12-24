// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataExchangeSubscriptionLinkedDatasetMap({
  /// (Output)
  /// Output only. Name of the linked dataset, e.g. projects/subscriberproject/datasets/linkedDataset
  final pulumi.Input<String?>? linkedDataset,

  /// (Output)
  /// Output only. Name of the Pub/Sub subscription, e.g. projects/subscriberproject/subscriptions/subscriptions/sub_id
  final pulumi.Input<String?>? linkedPubsubSubscription,

  /// (Output)
  /// Output only. Listing for which linked resource is created.
  final pulumi.Input<String?>? listing,

  /// (Required) The identifier for this object. Format specified above.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedDataset': ?linkedDataset,
      'linkedPubsubSubscription': ?linkedPubsubSubscription,
      'listing': ?listing,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedDataset: pulumi.decodeOptionalInput(
        map['linkedDataset'],
        pulumi.decodeString,
      ),
      linkedPubsubSubscription: pulumi.decodeOptionalInput(
        map['linkedPubsubSubscription'],
        pulumi.decodeString,
      ),
      listing: pulumi.decodeOptionalInput(map['listing'], pulumi.decodeString),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
