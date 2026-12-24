// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_routing_address_filter.dart';

/// Result data returned by getEmailRoutingAddress.
class const GetEmailRoutingAddressResult({
  /// Identifier.
  final String? accountId,

  /// The date and time the destination address has been created.
  final String? created,

  /// Destination address identifier.
  final String? destinationAddressIdentifier,

  /// The contact email address of the user.
  final String? email,
  final GetEmailRoutingAddressFilter? filter,

  /// Destination address identifier.
  final String? id,

  /// The date and time the destination address was last modified.
  final String? modified,

  /// Destination address tag. (Deprecated, replaced by destination address identifier)
  final String? tag,

  /// The date and time the destination address has been verified. Null means not verified yet.
  final String? verified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'destinationAddressIdentifier': ?destinationAddressIdentifier,
      'email': ?email,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'modified': ?modified,
      'tag': ?tag,
      'verified': ?verified,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      destinationAddressIdentifier: pulumi.decodeOptional(
        map['destinationAddressIdentifier'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetEmailRoutingAddressFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      tag: pulumi.decodeOptional(map['tag'], pulumi.decodeString),
      verified: pulumi.decodeOptional(map['verified'], pulumi.decodeString),
    );
  }
}
