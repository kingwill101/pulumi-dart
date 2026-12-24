// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceIntegrationKmsServerSideEncryption({
  /// KMS key ID. This value can be a key ID, key ARN, alias name, or alias ARN.
  final pulumi.Input<String?>? kmsKeyId,

  /// Specifies whether KMS integration is enabled. Valid values are `DISABLED` and `ENABLED`.
  final pulumi.Input<String?>? optInStatus,

  /// Type of KMS key used. Valid values are `CUSTOMER_MANAGED_KEY` and `AWS_OWNED_KMS_KEY`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      'optInStatus': ?optInStatus,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      optInStatus: pulumi.decodeOptionalInput(
        map['optInStatus'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
