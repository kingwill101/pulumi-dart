// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Active Directory Application
class const AzureActiveDirectoryAppResponse({
  /// Key used to authenticate to the Azure Active Directory Application
  final pulumi.Input<String?>? appKey,

  /// Application ID of the Azure Active Directory Application
  final pulumi.Input<String?>? applicationId,

  /// Ignore checking azure permissions on the AAD app
  final pulumi.Input<bool?>? ignoreAzurePermissions,

  /// Tenant id of the customer
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appKey': ?appKey,
      'applicationId': ?applicationId,
      'ignoreAzurePermissions': ?ignoreAzurePermissions,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appKey: pulumi.decodeOptionalInput(map['appKey'], pulumi.decodeString),
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      ignoreAzurePermissions: pulumi.decodeOptionalInput(
        map['ignoreAzurePermissions'],
        pulumi.decodeBool,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
