// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CollectorBodyAgentSpnPropertiesResponse({
  /// Application/client Id for the service principal with which the on-premise management/data plane components would communicate with our Azure services.
  final pulumi.Input<String?>? applicationId,

  /// Intended audience for the service principal.
  final pulumi.Input<String?>? audience,

  /// AAD Authority URL which was used to request the token for the service principal.
  final pulumi.Input<String?>? authority,

  /// Object Id of the service principal with which the on-premise management/data plane components would communicate with our Azure services.
  final pulumi.Input<String?>? objectId,

  /// Tenant Id for the service principal with which the on-premise management/data plane components would communicate with our Azure services.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'audience': ?audience,
      'authority': ?authority,
      'objectId': ?objectId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      authority: pulumi.decodeOptionalInput(
        map['authority'],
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
