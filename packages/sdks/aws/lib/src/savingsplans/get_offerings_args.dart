// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_offerings_filter.dart';

/// {@template pulumi_savingsplans_get_offerings_get_offerings_args_doc}
/// Arguments for getOfferings.
/// {@endtemplate}
/// {@macro pulumi_savingsplans_get_offerings_get_offerings_args_doc}
class const GetOfferingsArgs({
  /// List of currencies.
  final pulumi.Input<List<String>?>? currencies,

  /// List of descriptions.
  final pulumi.Input<List<String>?>? descriptions,

  /// List of durations, in seconds.
  final pulumi.Input<List<int>?>? durations,

  /// List of filters. See Filter.
  final pulumi.Input<List<GetOfferingsFilter>?>? filters,

  /// List of offering IDs.
  final pulumi.Input<List<String>?>? offeringIds,

  /// List of operations.
  final pulumi.Input<List<String>?>? operations,

  /// List of payment options.
  final pulumi.Input<List<String>?>? paymentOptions,

  /// List of plan types.
  final pulumi.Input<List<String>?>? planTypes,

  /// Product type.
  final pulumi.Input<String?>? productType,

  /// List of service codes.
  final pulumi.Input<List<String>?>? serviceCodes,

  /// List of usage types.
  final pulumi.Input<List<String>?>? usageTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currencies': ?currencies,
      'descriptions': ?descriptions,
      'durations': ?durations,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetOfferingsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetOfferingsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'offeringIds': ?offeringIds,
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
      currencies: pulumi.decodeOptionalInput(
        map['currencies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      descriptions: pulumi.decodeOptionalInput(
        map['descriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      durations: pulumi.decodeOptionalInput(
        map['durations'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetOfferingsFilter.fromMap),
      ),
      offeringIds: pulumi.decodeOptionalInput(
        map['offeringIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      operations: pulumi.decodeOptionalInput(
        map['operations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      paymentOptions: pulumi.decodeOptionalInput(
        map['paymentOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      planTypes: pulumi.decodeOptionalInput(
        map['planTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      productType: pulumi.decodeOptionalInput(
        map['productType'],
        pulumi.decodeString,
      ),
      serviceCodes: pulumi.decodeOptionalInput(
        map['serviceCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      usageTypes: pulumi.decodeOptionalInput(
        map['usageTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
