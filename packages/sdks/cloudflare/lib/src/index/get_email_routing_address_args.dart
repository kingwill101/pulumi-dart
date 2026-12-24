// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_routing_address_filter.dart';

/// {@template pulumi_index_get_email_routing_address_get_email_routing_address_args_doc}
/// Arguments for getEmailRoutingAddress.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_routing_address_get_email_routing_address_args_doc}
class const GetEmailRoutingAddressArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Destination address identifier.
  final pulumi.Input<String?>? destinationAddressIdentifier,
  final pulumi.Input<GetEmailRoutingAddressFilter?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'destinationAddressIdentifier': ?destinationAddressIdentifier,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetEmailRoutingAddressFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      destinationAddressIdentifier: pulumi.decodeOptionalInput(
        map['destinationAddressIdentifier'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetEmailRoutingAddressFilter.fromMap,
      ),
    );
  }
}
