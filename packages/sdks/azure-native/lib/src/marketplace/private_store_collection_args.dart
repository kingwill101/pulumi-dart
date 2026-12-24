// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_marketplace_private_store_collection_args_doc}
/// The set of arguments for PrivateStoreCollection.
/// {@endtemplate}
/// {@macro pulumi_marketplace_private_store_collection_args_doc}
class const PrivateStoreCollectionArgs({
  /// Indicating whether all subscriptions are selected (=true) or not (=false).
  final pulumi.Input<bool?>? allSubscriptions,

  /// Gets or sets the association with Commercial's Billing Account.
  final pulumi.Input<String?>? claim,

  /// The collection ID
  final pulumi.Input<String?>? collectionId,

  /// Gets or sets collection name.
  final pulumi.Input<String?>? collectionName,

  /// Indicating whether the collection is enabled or disabled.
  final pulumi.Input<bool?>? enabled,

  /// The store ID - must use the tenant ID
  required final pulumi.Input<String> privateStoreId,

  /// Gets or sets subscription ids list. Empty list indicates all subscriptions are selected, null indicates no update is done, explicit list indicates the explicit selected subscriptions. On insert, null is considered as bad request
  final pulumi.Input<List<String>?>? subscriptionsList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allSubscriptions': ?allSubscriptions,
      'claim': ?claim,
      'collectionId': ?collectionId,
      'collectionName': ?collectionName,
      'enabled': ?enabled,
      'privateStoreId': privateStoreId,
      'subscriptionsList': ?subscriptionsList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allSubscriptions: pulumi.decodeOptionalInput(
        map['allSubscriptions'],
        pulumi.decodeBool,
      ),
      claim: pulumi.decodeOptionalInput(map['claim'], pulumi.decodeString),
      collectionId: pulumi.decodeOptionalInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      collectionName: pulumi.decodeOptionalInput(
        map['collectionName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      privateStoreId: pulumi.decodeInput(
        map['privateStoreId'],
        pulumi.decodeString,
      ),
      subscriptionsList: pulumi.decodeOptionalInput(
        map['subscriptionsList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
