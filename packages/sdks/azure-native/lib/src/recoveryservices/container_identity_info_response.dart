// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container identity information
class const ContainerIdentityInfoResponse({
  /// Protection container identity - AAD Tenant
  final pulumi.Input<String?>? aadTenantId,

  /// Protection container identity - Audience
  final pulumi.Input<String?>? audience,

  /// Protection container identity - AAD Service Principal
  final pulumi.Input<String?>? servicePrincipalClientId,

  /// Unique name of the container
  final pulumi.Input<String?>? uniqueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadTenantId': ?aadTenantId,
      'audience': ?audience,
      'servicePrincipalClientId': ?servicePrincipalClientId,
      'uniqueName': ?uniqueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadTenantId: pulumi.decodeOptionalInput(
        map['aadTenantId'],
        pulumi.decodeString,
      ),
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      servicePrincipalClientId: pulumi.decodeOptionalInput(
        map['servicePrincipalClientId'],
        pulumi.decodeString,
      ),
      uniqueName: pulumi.decodeOptionalInput(
        map['uniqueName'],
        pulumi.decodeString,
      ),
    );
  }
}
