// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Collector agent SPN details class.
class const CollectorAgentSpnPropertiesBaseResponse({
  /// Gets the AAD application id.
  final pulumi.Input<String?>? applicationId,

  /// Gets the AAD audience url.
  final pulumi.Input<String?>? audience,

  /// Gets the AAD authority endpoint.
  final pulumi.Input<String?>? authority,

  /// Gets the object id of the AAD application.
  final pulumi.Input<String?>? objectId,

  /// Gets the tenant id of the AAD application.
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
