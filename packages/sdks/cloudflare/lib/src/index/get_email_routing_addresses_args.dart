// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_email_routing_addresses_get_email_routing_addresses_args_doc}
/// Arguments for getEmailRoutingAddresses.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_routing_addresses_get_email_routing_addresses_args_doc}
class const GetEmailRoutingAddressesArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Sorts results in an ascending or descending order.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filter by verified destination addresses.
  final pulumi.Input<bool?>? verified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'verified': ?verified,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      verified: pulumi.decodeOptionalInput(map['verified'], pulumi.decodeBool),
    );
  }
}
