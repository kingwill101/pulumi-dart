// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings to enable AAD authentication on the cluster.
class const AzureActiveDirectoryResponse({
  /// Azure active directory client application id.
  final pulumi.Input<String?>? clientApplication,

  /// Azure active directory cluster application id.
  final pulumi.Input<String?>? clusterApplication,

  /// Azure active directory tenant id.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientApplication': ?clientApplication,
      'clusterApplication': ?clusterApplication,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientApplication: pulumi.decodeOptionalInput(
        map['clientApplication'],
        pulumi.decodeString,
      ),
      clusterApplication: pulumi.decodeOptionalInput(
        map['clusterApplication'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
