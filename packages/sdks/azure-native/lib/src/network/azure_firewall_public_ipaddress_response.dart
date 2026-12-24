// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Public IP Address associated with azure firewall.
class const AzureFirewallPublicIPAddressResponse({
  /// Public IP Address value.
  final pulumi.Input<String?>? address,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
    );
  }
}
