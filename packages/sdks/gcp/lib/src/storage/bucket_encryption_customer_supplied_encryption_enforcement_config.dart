// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketEncryptionCustomerSuppliedEncryptionEnforcementConfig({
  /// Time from which the config was effective.
  final pulumi.Input<String?>? effectiveTime,

  /// Whether Customer Supplied Encryption (CSEK) is restricted for new objects within the bucket. If FullyRestricted, new objects can't be created using CSEK encryption. If NotRestricted or unset, creation of new objects with CSEK encryption is allowed.
  required final pulumi.Input<String> restrictionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveTime': ?effectiveTime,
      'restrictionMode': restrictionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveTime: pulumi.decodeOptionalInput(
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
