// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoleRoleLastUsed({
  /// The date and time, in RFC 3339 format, that the role was last used.
  required final pulumi.Input<String> lastUsedDate,

  /// The name of the AWS Region in which the role was last used.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lastUsedDate': lastUsedDate, 'region': region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUsedDate: pulumi.decodeInput(
        map['lastUsedDate'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
