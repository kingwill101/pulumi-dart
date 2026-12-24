// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_routing_addresses_result.dart';

/// Result data returned by getEmailRoutingAddresses.
class const GetEmailRoutingAddressesInvokeResult({
  /// Identifier.
  final String? accountId,

  /// Sorts results in an ascending or descending order.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetEmailRoutingAddressesResult>? results,

  /// Filter by verified destination addresses.
  final bool? verified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEmailRoutingAddressesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'verified': ?verified,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEmailRoutingAddressesResult.fromMap,
        ),
      ),
      verified: pulumi.decodeOptional(map['verified'], pulumi.decodeBool),
    );
  }
}
