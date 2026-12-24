// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Available configurations to provision an Instance.
class const Config({
  /// The Customer Managed Encryption Key (CMEK) used for data encryption. The CMEK name should follow the format of `projects/([^/]+)/locations/([^/]+)/keyRings/([^/]+)/cryptoKeys/([^/]+)`, where the `location` must match InstanceConfig.location.
  required final pulumi.Input<String> cmekKeyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cmekKeyName': cmekKeyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cmekKeyName: pulumi.decodeInput(map['cmekKeyName'], pulumi.decodeString),
    );
  }
}
