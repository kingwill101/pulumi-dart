// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity provider details.
class const IdentityProviderDetailsResponse({
  /// The base authority for Azure Active Directory authentication.
  final pulumi.Input<String?>? aadAuthority,

  /// The application/client Id for the service principal with which the on-premise management/data plane components would communicate with our Azure services.
  final pulumi.Input<String?>? applicationId,

  /// The intended Audience of the service principal with which the on-premise management/data plane components would communicate with our Azure services.
  final pulumi.Input<String?>? audience,

  /// The object Id of the service principal with which the on-premise management/data plane components would communicate with our Azure services.
  final pulumi.Input<String?>? objectId,

  /// The tenant Id for the service principal with which the on-premise management/data plane components would communicate with our Azure services.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuthority': ?aadAuthority,
      'applicationId': ?applicationId,
      'audience': ?audience,
      'objectId': ?objectId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuthority: pulumi.decodeOptionalInput(
        map['aadAuthority'],
        pulumi.decodeString,
      ),
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
