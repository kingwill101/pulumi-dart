// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserAddress({
  /// The country that this address is in.
  required final pulumi.Input<String> country,

  /// The name that is typically displayed when the name is shown for display.
  required final pulumi.Input<String> formatted,

  /// The address locality.
  required final pulumi.Input<String> locality,

  /// The postal code of the address.
  required final pulumi.Input<String> postalCode,

  /// When `true`, this is the primary phone number associated with the user.
  required final pulumi.Input<bool> primary,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  required final pulumi.Input<String> region,

  /// The street of the address.
  required final pulumi.Input<String> streetAddress,

  /// The type of phone number.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'country': country,
      'formatted': formatted,
      'locality': locality,
      'postalCode': postalCode,
      'primary': primary,
      'region': region,
      'streetAddress': streetAddress,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      country: pulumi.decodeInput(map['country'], pulumi.decodeString),
      formatted: pulumi.decodeInput(map['formatted'], pulumi.decodeString),
      locality: pulumi.decodeInput(map['locality'], pulumi.decodeString),
      postalCode: pulumi.decodeInput(map['postalCode'], pulumi.decodeString),
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeBool),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      streetAddress: pulumi.decodeInput(
        map['streetAddress'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
