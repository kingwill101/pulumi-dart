// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a policy that determines how resources within the search service are to be encrypted with customer managed keys.
class const EncryptionWithCmkResponse({
  /// Returns the status of search service compliance with respect to non-CMK-encrypted objects. If a service has more than one unencrypted object, and enforcement is enabled, the service is marked as noncompliant.
  required final pulumi.Input<String> encryptionComplianceStatus,

  /// Describes how a search service should enforce compliance if it finds objects that aren't encrypted with the customer-managed key.
  final pulumi.Input<String?>? enforcement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionComplianceStatus': encryptionComplianceStatus,
      'enforcement': ?enforcement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionComplianceStatus: pulumi.decodeInput(
        map['encryptionComplianceStatus'],
        pulumi.decodeString,
      ),
      enforcement: pulumi.decodeOptionalInput(
        map['enforcement'],
        pulumi.decodeString,
      ),
    );
  }
}
