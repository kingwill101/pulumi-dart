// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegistrationCode.
class const GetRegistrationCodeResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// The CA certificate registration code.
  final String? registrationCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'region': ?region,
      'registrationCode': ?registrationCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registrationCode: pulumi.decodeOptional(
        map['registrationCode'],
        pulumi.decodeString,
      ),
    );
  }
}
