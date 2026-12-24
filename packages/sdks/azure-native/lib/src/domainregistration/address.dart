// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Address information for domain registration.
class const Address({
  /// First line of an Address.
  required final pulumi.Input<String> address1,

  /// The second line of the Address. Optional.
  final pulumi.Input<String?>? address2,

  /// The city for the address.
  required final pulumi.Input<String> city,

  /// The country for the address.
  required final pulumi.Input<String> country,

  /// The postal code for the address.
  required final pulumi.Input<String> postalCode,

  /// The state or province for the address.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address1': address1,
      'address2': ?address2,
      'city': city,
      'country': country,
      'postalCode': postalCode,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address1: pulumi.decodeInput(map['address1'], pulumi.decodeString),
      address2: pulumi.decodeOptionalInput(
        map['address2'],
        pulumi.decodeString,
      ),
      city: pulumi.decodeInput(map['city'], pulumi.decodeString),
      country: pulumi.decodeInput(map['country'], pulumi.decodeString),
      postalCode: pulumi.decodeInput(map['postalCode'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
