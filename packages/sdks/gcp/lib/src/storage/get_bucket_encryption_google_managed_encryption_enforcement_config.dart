// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketEncryptionGoogleManagedEncryptionEnforcementConfig({
  /// Time from which the config was effective. This is service-provided.
  required final pulumi.Input<String> effectiveTime,

  /// Whether GMEK is restricted for new objects within the bucket. If FullyRestricted, new objects can't be created using GMEK encryption. If NotRestricted or unset, creation of new objects with GMEK encryption is allowed.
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
