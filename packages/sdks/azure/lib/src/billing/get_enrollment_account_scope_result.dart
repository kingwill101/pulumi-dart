// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEnrollmentAccountScope.
class const GetEnrollmentAccountScopeResult({
  final String? billingAccountName,
  final String? enrollmentAccountName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': ?billingAccountName,
      'enrollmentAccountName': ?enrollmentAccountName,
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountName: pulumi.decodeOptional(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      enrollmentAccountName: pulumi.decodeOptional(
        map['enrollmentAccountName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
    );
  }
}
