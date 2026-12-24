// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity provider input.
class const IdentityProviderInput({
  /// The base authority for Azure Active Directory authentication.
  required final pulumi.Input<String> aadAuthority,

  /// The application/client Id for the service principal with which the on-premise management/data plane components would communicate with our Azure services.
  required final pulumi.Input<String> applicationId,

  /// The intended Audience of the service principal with which the on-premise management/data plane components would communicate with our Azure services.
  required final pulumi.Input<String> audience,

  /// The object Id of the service principal with which the on-premise management/data plane components would communicate with our Azure services.
  required final pulumi.Input<String> objectId,

  /// The tenant Id for the service principal with which the on-premise management/data plane components would communicate with our Azure services.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuthority': aadAuthority,
      'applicationId': applicationId,
      'audience': audience,
      'objectId': objectId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuthority: pulumi.decodeInput(
        map['aadAuthority'],
        pulumi.decodeString,
      ),
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      audience: pulumi.decodeInput(map['audience'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
