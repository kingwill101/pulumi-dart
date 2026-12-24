// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Savings settings class.
class const SavingsSettingsResponse({
  /// Gets or sets the Azure offer code.
  final pulumi.Input<String?>? azureOfferCode,

  /// Gets or sets the savings options.
  final pulumi.Input<String?>? savingsOptions,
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
        pulumi.decodeString,
      ),
      savingsOptions: pulumi.decodeOptionalInput(
        map['savingsOptions'],
        pulumi.decodeString,
      ),
    );
  }
}
