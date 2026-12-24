// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_offerings_filter.dart';
import 'get_offerings_offering.dart';

/// Result data returned by getOfferings.
class const GetOfferingsResult({
  final List<String>? currencies,
  final List<String>? descriptions,
  final List<int>? durations,
  final List<GetOfferingsFilter>? filters,
  final List<String>? offeringIds,

  /// List of Savings Plans Offerings. See `offerings` Attribute Reference.
  final List<GetOfferingsOffering>? offerings,
  final List<String>? operations,
  final List<String>? paymentOptions,
  final List<String>? planTypes,
  final String? productType,
  final List<String>? serviceCodes,
  final List<String>? usageTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currencies': ?currencies,
      'descriptions': ?descriptions,
      'durations': ?durations,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetOfferingsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'offeringIds': ?offeringIds,
      'offerings': ?switch (offerings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetOfferingsOffering, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'operations': ?operations,
      'paymentOptions': ?paymentOptions,
      'planTypes': ?planTypes,
      'productType': ?productType,
      'serviceCodes': ?serviceCodes,
      'usageTypes': ?usageTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currencies: pulumi.decodeOptional(
        map['currencies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      descriptions: pulumi.decodeOptional(
        map['descriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      durations: pulumi.decodeOptional(
        map['durations'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetOfferingsFilter.fromMap),
      ),
      offeringIds: pulumi.decodeOptional(
        map['offeringIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      offerings: pulumi.decodeOptional(
        map['offerings'],
        (value) => pulumi.decodeObjectList(value, GetOfferingsOffering.fromMap),
      ),
      operations: pulumi.decodeOptional(
        map['operations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      paymentOptions: pulumi.decodeOptional(
        map['paymentOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      planTypes: pulumi.decodeOptional(
        map['planTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      productType: pulumi.decodeOptional(
        map['productType'],
        pulumi.decodeString,
      ),
      serviceCodes: pulumi.decodeOptional(
        map['serviceCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      usageTypes: pulumi.decodeOptional(
        map['usageTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
