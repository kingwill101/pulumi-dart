// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity model.
class const IdentityModelResponse({
  /// Gets or sets the authority of the SPN with which MigrateAgent communicates to service.
  final pulumi.Input<String?>? aadAuthority,

  /// Gets or sets the client/application Id of the SPN with which MigrateAgent communicates to
  /// service.
  final pulumi.Input<String?>? applicationId,

  /// Gets or sets the audience of the SPN with which MigrateAgent communicates to service.
  final pulumi.Input<String?>? audience,

  /// Gets or sets the object Id of the SPN with which MigrateAgent communicates to service.
  final pulumi.Input<String?>? objectId,

  /// Gets or sets the tenant Id of the SPN with which MigrateAgent communicates to service.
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
