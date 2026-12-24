// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSas.
class const GetSasResult({
  final String? connectionString,
  final String? expiry,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The computed Event Hub Shared Access Signature (SAS).
  final String? sas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'expiry': ?expiry,
      'id': ?id,
      'sas': ?sas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptional(
        map['connectionString'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeOptional(map['expiry'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sas: pulumi.decodeOptional(map['sas'], pulumi.decodeString),
    );
  }
}
