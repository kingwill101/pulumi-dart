// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_origin_trust_store_filter.dart';

/// {@template pulumi_index_get_custom_origin_trust_store_get_custom_origin_trust_store_args_doc}
/// Arguments for getCustomOriginTrustStore.
/// {@endtemplate}
/// {@macro pulumi_index_get_custom_origin_trust_store_get_custom_origin_trust_store_args_doc}
class const GetCustomOriginTrustStoreArgs({
  /// Certificate identifier tag.
  final pulumi.Input<String?>? customOriginTrustStoreId,
  final pulumi.Input<GetCustomOriginTrustStoreFilter?>? filter,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customOriginTrustStoreId': ?customOriginTrustStoreId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetCustomOriginTrustStoreFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customOriginTrustStoreId: pulumi.decodeOptionalInput(
        map['customOriginTrustStoreId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetCustomOriginTrustStoreFilter.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
