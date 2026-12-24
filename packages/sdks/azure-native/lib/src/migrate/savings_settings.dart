// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Savings settings class.
class const SavingsSettings({
  /// Gets or sets the Azure offer code.
  final pulumi.Input<dynamic>? azureOfferCode,

  /// Gets or sets the savings options.
  final pulumi.Input<dynamic>? savingsOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureOfferCode': ?azureOfferCode,
      'savingsOptions': ?savingsOptions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureOfferCode: pulumi.decodeOptionalInput(
        map['azureOfferCode'],
        (value) => value,
      ),
      savingsOptions: pulumi.decodeOptionalInput(
        map['savingsOptions'],
        (value) => value,
      ),
    );
  }
}
