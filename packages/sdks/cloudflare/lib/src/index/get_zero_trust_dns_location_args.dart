// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dns_location_filter.dart';

/// {@template pulumi_index_get_zero_trust_dns_location_get_zero_trust_dns_location_args_doc}
/// Arguments for getZeroTrustDnsLocation.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dns_location_get_zero_trust_dns_location_args_doc}
class const GetZeroTrustDnsLocationArgs({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustDnsLocationFilter?>? filter,
  final pulumi.Input<String?>? locationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustDnsLocationFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'locationId': ?locationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustDnsLocationFilter.fromMap,
      ),
      locationId: pulumi.decodeOptionalInput(
        map['locationId'],
        pulumi.decodeString,
      ),
    );
  }
}
