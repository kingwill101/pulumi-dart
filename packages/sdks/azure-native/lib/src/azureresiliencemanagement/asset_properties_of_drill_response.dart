// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Drill asset properties.
class const AssetPropertiesOfDrillResponse({
  /// Region where Drill's internal resources will be created.
  required final pulumi.Input<String> region,

  /// Resource group where Drill's internal resources will be created. If not specified, defaults to 'AzureResilienceManagementDrills'. This value is immutable after drill creation.
  final pulumi.Input<String?>? resourceGroup,

  /// Subscription where Drill's internal resources will be created.
  required final pulumi.Input<String> subscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': region,
      'resourceGroup': ?resourceGroup,
      'subscription': subscription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      subscription: pulumi.decodeInput(
        map['subscription'],
        pulumi.decodeString,
      ),
    );
  }
}
