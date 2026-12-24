// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPrivateStoreCollection.
class const GetPrivateStoreCollectionResult({
  /// Indicating whether all subscriptions are selected (=true) or not (=false).
  final bool? allSubscriptions,

  /// Gets list of collection rules
  final List<RuleResponse>? appliedRules,

  /// Indicating whether all items are approved for this collection (=true) or not (=false).
  final bool? approveAllItems,

  /// Gets the modified date of all items approved.
  final String? approveAllItemsModifiedAt,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the association with Commercial's Billing Account.
  final String? claim,

  /// Gets collection Id.
  final String? collectionId,

  /// Gets or sets collection name.
  final String? collectionName,

  /// Indicating whether the collection is enabled or disabled.
  final bool? enabled,

  /// The resource ID.
  final String? id,

  /// The name of the resource.
  final String? name,

  /// Gets the number of offers associated with the collection.
  final double? numberOfOffers,

  /// Gets or sets subscription ids list. Empty list indicates all subscriptions are selected, null indicates no update is done, explicit list indicates the explicit selected subscriptions. On insert, null is considered as bad request
  final List<String>? subscriptionsList,

  /// Metadata pertaining to creation and last modification of the resource
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allSubscriptions': ?allSubscriptions,
      'appliedRules': ?switch (appliedRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RuleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'approveAllItems': ?approveAllItems,
      'approveAllItemsModifiedAt': ?approveAllItemsModifiedAt,
      'azureApiVersion': ?azureApiVersion,
      'claim': ?claim,
      'collectionId': ?collectionId,
      'collectionName': ?collectionName,
      'enabled': ?enabled,
      'id': ?id,
      'name': ?name,
      'numberOfOffers': ?numberOfOffers,
      'subscriptionsList': ?subscriptionsList,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allSubscriptions: pulumi.decodeOptional(
        map['allSubscriptions'],
        pulumi.decodeBool,
      ),
      appliedRules: pulumi.decodeOptional(
        map['appliedRules'],
        (value) => pulumi.decodeObjectList(value, RuleResponse.fromMap),
      ),
      approveAllItems: pulumi.decodeOptional(
        map['approveAllItems'],
        pulumi.decodeBool,
      ),
      approveAllItemsModifiedAt: pulumi.decodeOptional(
        map['approveAllItemsModifiedAt'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      claim: pulumi.decodeOptional(map['claim'], pulumi.decodeString),
      collectionId: pulumi.decodeOptional(
        map['collectionId'],
        pulumi.decodeString,
      ),
      collectionName: pulumi.decodeOptional(
        map['collectionName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numberOfOffers: pulumi.decodeOptional(
        map['numberOfOffers'],
        pulumi.decodeNumber,
      ),
      subscriptionsList: pulumi.decodeOptional(
        map['subscriptionsList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
