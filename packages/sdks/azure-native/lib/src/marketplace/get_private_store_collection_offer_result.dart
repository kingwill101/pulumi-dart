// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPrivateStoreCollectionOffer.
class const GetPrivateStoreCollectionOfferResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Private store offer creation date
  final String? createdAt,

  /// Identifier for purposes of race condition
  final String? eTag,

  /// Icon File Uris
  final Map<String, String>? iconFileUris,

  /// The resource ID.
  final String? id,

  /// Private store offer modification date
  final String? modifiedAt,

  /// The name of the resource.
  final String? name,

  /// It will be displayed prominently in the marketplace
  final String? offerDisplayName,

  /// Offer plans
  final List<PlanResponse>? plans,

  /// Private store unique id
  final String? privateStoreId,

  /// Publisher name that will be displayed prominently in the marketplace
  final String? publisherDisplayName,

  /// Plan ids limitation for this offer
  final List<String>? specificPlanIdsLimitation,

  /// Metadata pertaining to creation and last modification of the resource
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,

  /// Offers unique id
  final String? uniqueOfferId,

  /// Indicating whether the offer was not updated to db (true = not updated). If the allow list is identical to the existed one in db, the offer would not be updated.
  final bool? updateSuppressedDueIdempotence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdAt': ?createdAt,
      'eTag': ?eTag,
      'iconFileUris': ?iconFileUris,
      'id': ?id,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'offerDisplayName': ?offerDisplayName,
      'plans': ?switch (plans) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PlanResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'privateStoreId': ?privateStoreId,
      'publisherDisplayName': ?publisherDisplayName,
      'specificPlanIdsLimitation': ?specificPlanIdsLimitation,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'uniqueOfferId': ?uniqueOfferId,
      'updateSuppressedDueIdempotence': ?updateSuppressedDueIdempotence,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      iconFileUris: pulumi.decodeOptional(
        map['iconFileUris'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offerDisplayName: pulumi.decodeOptional(
        map['offerDisplayName'],
        pulumi.decodeString,
      ),
      plans: pulumi.decodeOptional(
        map['plans'],
        (value) => pulumi.decodeObjectList(value, PlanResponse.fromMap),
      ),
      privateStoreId: pulumi.decodeOptional(
        map['privateStoreId'],
        pulumi.decodeString,
      ),
      publisherDisplayName: pulumi.decodeOptional(
        map['publisherDisplayName'],
        pulumi.decodeString,
      ),
      specificPlanIdsLimitation: pulumi.decodeOptional(
        map['specificPlanIdsLimitation'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uniqueOfferId: pulumi.decodeOptional(
        map['uniqueOfferId'],
        pulumi.decodeString,
      ),
      updateSuppressedDueIdempotence: pulumi.decodeOptional(
        map['updateSuppressedDueIdempotence'],
        pulumi.decodeBool,
      ),
    );
  }
}
