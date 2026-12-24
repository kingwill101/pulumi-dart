// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Confluent Offer detail
class const OfferDetailResponse({
  /// Offer Id
  required final pulumi.Input<String> id,

  /// Offer Plan Id
  required final pulumi.Input<String> planId,

  /// Offer Plan Name
  required final pulumi.Input<String> planName,

  /// Private Offer Id
  final pulumi.Input<String?>? privateOfferId,

  /// Array of Private Offer Ids
  final pulumi.Input<List<String>?>? privateOfferIds,

  /// Publisher Id
  required final pulumi.Input<String> publisherId,

  /// SaaS Offer Status
  required final pulumi.Input<String> status,

  /// Offer Plan Term Id
  final pulumi.Input<String?>? termId,

  /// Offer Plan Term unit
  required final pulumi.Input<String> termUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'planId': planId,
      'planName': planName,
      'privateOfferId': ?privateOfferId,
      'privateOfferIds': ?privateOfferIds,
      'publisherId': publisherId,
      'status': status,
      'termId': ?termId,
      'termUnit': termUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      planId: pulumi.decodeInput(map['planId'], pulumi.decodeString),
      planName: pulumi.decodeInput(map['planName'], pulumi.decodeString),
      privateOfferId: pulumi.decodeOptionalInput(
        map['privateOfferId'],
        pulumi.decodeString,
      ),
      privateOfferIds: pulumi.decodeOptionalInput(
        map['privateOfferIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publisherId: pulumi.decodeInput(map['publisherId'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      termId: pulumi.decodeOptionalInput(map['termId'], pulumi.decodeString),
      termUnit: pulumi.decodeInput(map['termUnit'], pulumi.decodeString),
    );
  }
}
