// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketEncryptionCustomerManagedEncryptionEnforcementConfig({
  /// Time from which the config was effective. This is service-provided.
  required final pulumi.Input<String> effectiveTime,

  /// Whether CMEK is restricted for new objects within the bucket. If FullyRestricted, new objects can't be created using CMEK encryption. If NotRestricted or unset, creation of new objects with CMEK encryption is allowed.
  required final pulumi.Input<String> restrictionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveTime': effectiveTime,
      'restrictionMode': restrictionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveTime: pulumi.decodeInput(
        map['effectiveTime'],
        pulumi.decodeString,
      ),
      restrictionMode: pulumi.decodeInput(
        map['restrictionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
