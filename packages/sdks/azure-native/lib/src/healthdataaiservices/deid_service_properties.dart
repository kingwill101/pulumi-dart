// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_network_access.dart';

/// Details of the HealthDataAIServices DeidService.
class const DeidServiceProperties({
  /// Gets or sets allow or disallow public network access to resource
  final pulumi.Input<PublicNetworkAccess?>? publicNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicNetworkAccess':
          ?pulumi.Input.mapOptionalInputValue<PublicNetworkAccess, String>(
            publicNetworkAccess,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicNetworkAccess: pulumi.decodeEnumOptionalInput(
        map['publicNetworkAccess'],
        PublicNetworkAccess.fromValue,
      ),
    );
  }
}
