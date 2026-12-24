// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Class for ACR Properties.
class const ACRPropertiesResponse({
  /// Gets or sets the azure container registry name.
  final pulumi.Input<String?>? registryName,

  /// Gets or sets the resource group of the resource.
  final pulumi.Input<String?>? resourceGroup,

  /// Gets or sets the subscription id of the resource.
  final pulumi.Input<String?>? subscriptionId,

  /// Gets or sets the tenant id.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryName': ?registryName,
      'resourceGroup': ?resourceGroup,
      'subscriptionId': ?subscriptionId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryName: pulumi.decodeOptionalInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
