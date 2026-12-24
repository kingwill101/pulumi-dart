// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Service principal metadata.
class const ServicePrincipalResponse({
  /// App id of service principal.
  required final pulumi.Input<String> appId,

  /// Expiration time of service principal credentials.
  final pulumi.Input<String?>? credentialsExpireOn,

  /// Id of service principal.
  required final pulumi.Input<String> id,

  /// Tenant id of service principal.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'credentialsExpireOn': ?credentialsExpireOn,
      'id': id,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      credentialsExpireOn: pulumi.decodeOptionalInput(
        map['credentialsExpireOn'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
