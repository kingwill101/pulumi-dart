// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Class for site properties.
class const SiteSpnPropertiesResponse({
  /// Gets or sets the AAD Authority URL which was used to request the token for
  /// the
  /// service principal.
  final pulumi.Input<String?>? aadAuthority,

  /// Gets or sets the application/client Id for the service principal with which
  /// the
  /// on-premise management/data plane components would communicate
  /// with our Azure
  /// services.
  final pulumi.Input<String?>? applicationId,

  /// Gets or sets the intended audience for the service principal.
  final pulumi.Input<String?>? audience,

  /// Gets or sets the object Id of the service principal with which the on-premise
  ///
  /// management/data plane components would communicate with our Azure
  /// services.
  final pulumi.Input<String?>? objectId,

  /// Gets or sets the raw certificate data for building certificate expiry flows.
  final pulumi.Input<String?>? rawCertData,

  /// Gets or sets the tenant Id for the service principal with which the
  /// on-premise
  /// management/data plane components would communicate with
  /// our Azure services.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuthority': ?aadAuthority,
      'applicationId': ?applicationId,
      'audience': ?audience,
      'objectId': ?objectId,
      'rawCertData': ?rawCertData,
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
      rawCertData: pulumi.decodeOptionalInput(
        map['rawCertData'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
