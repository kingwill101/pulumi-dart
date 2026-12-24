// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Consent link definition
class const ConsentLinkParameterDefinition({
  /// AAD OID (user or group) if the principal type is ActiveDirectory. MSA PUID if the principal type is MicrosoftAccount
  final pulumi.Input<String?>? objectId,

  /// Name of the parameter in the connection provider's OAuth settings
  final pulumi.Input<String?>? parameterName,

  /// Name of the parameter in the connection provider's OAuth settings
  final pulumi.Input<String?>? redirectUrl,

  /// The tenant id
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectId': ?objectId,
      'parameterName': ?parameterName,
      'redirectUrl': ?redirectUrl,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      parameterName: pulumi.decodeOptionalInput(
        map['parameterName'],
        pulumi.decodeString,
      ),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
