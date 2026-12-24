// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistrationYearlyPrice({
  /// The three-letter currency code defined in ISO 4217.
  final pulumi.Input<String?>? currencyCode,

  /// The whole units of the amount. For example if currencyCode is "USD", then 1 unit is one US dollar.
  final pulumi.Input<String?>? units,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'currencyCode': ?currencyCode, 'units': ?units};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currencyCode: pulumi.decodeOptionalInput(
        map['currencyCode'],
        pulumi.decodeString,
      ),
      units: pulumi.decodeOptionalInput(map['units'], pulumi.decodeString),
    );
  }
}
