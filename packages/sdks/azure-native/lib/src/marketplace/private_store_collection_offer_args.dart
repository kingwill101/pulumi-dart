// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan.dart';

/// {@template pulumi_marketplace_private_store_collection_offer_args_doc}
/// The set of arguments for PrivateStoreCollectionOffer.
/// {@endtemplate}
/// {@macro pulumi_marketplace_private_store_collection_offer_args_doc}
class const PrivateStoreCollectionOfferArgs({
  /// The collection ID
  required final pulumi.Input<String> collectionId,

  /// Identifier for purposes of race condition
  final pulumi.Input<String?>? eTag,

  /// Icon File Uris
  final pulumi.Input<Map<String, String>?>? iconFileUris,

  /// The offer ID to update or delete
  final pulumi.Input<String?>? offerId,

  /// Offer plans
  final pulumi.Input<List<Plan>?>? plans,

  /// The store ID - must use the tenant ID
  required final pulumi.Input<String> privateStoreId,

  /// Plan ids limitation for this offer
  final pulumi.Input<List<String>?>? specificPlanIdsLimitation,

  /// Indicating whether the offer was not updated to db (true = not updated). If the allow list is identical to the existed one in db, the offer would not be updated.
  final pulumi.Input<bool?>? updateSuppressedDueIdempotence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': collectionId,
      'eTag': ?eTag,
      'iconFileUris': ?iconFileUris,
      'offerId': ?offerId,
      'plans':
          ?pulumi.Input.mapOptionalInputValue<
            List<Plan>,
            List<Map<String, dynamic>>
          >(
            plans,
            (value) => pulumi.Input.encodeList<Plan, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'privateStoreId': privateStoreId,
      'specificPlanIdsLimitation': ?specificPlanIdsLimitation,
      'updateSuppressedDueIdempotence': ?updateSuppressedDueIdempotence,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      iconFileUris: pulumi.decodeOptionalInput(
        map['iconFileUris'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      offerId: pulumi.decodeOptionalInput(map['offerId'], pulumi.decodeString),
      plans: pulumi.decodeOptionalInput(
        map['plans'],
        (value) => pulumi.decodeObjectList(value, Plan.fromMap),
      ),
      privateStoreId: pulumi.decodeInput(
        map['privateStoreId'],
        pulumi.decodeString,
      ),
      specificPlanIdsLimitation: pulumi.decodeOptionalInput(
        map['specificPlanIdsLimitation'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updateSuppressedDueIdempotence: pulumi.decodeOptionalInput(
        map['updateSuppressedDueIdempotence'],
        pulumi.decodeBool,
      ),
    );
  }
}
