// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings for the Cosmos DB database backing the service.
class const ServiceCosmosDbConfigurationInfoResponse({
  /// The URI of the customer-managed key for the backing database.
  final pulumi.Input<String?>? keyVaultKeyUri,

  /// The provisioned throughput for the backing database.
  final pulumi.Input<double?>? offerThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultKeyUri': ?keyVaultKeyUri,
      'offerThroughput': ?offerThroughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultKeyUri: pulumi.decodeOptionalInput(
        map['keyVaultKeyUri'],
        pulumi.decodeString,
      ),
      offerThroughput: pulumi.decodeOptionalInput(
        map['offerThroughput'],
        pulumi.decodeNumber,
      ),
    );
  }
}
