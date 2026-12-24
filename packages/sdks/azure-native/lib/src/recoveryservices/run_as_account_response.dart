// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CS Accounts Details.
class const RunAsAccountResponse({
  /// The CS RunAs account Id.
  final pulumi.Input<String?>? accountId,

  /// The CS RunAs account name.
  final pulumi.Input<String?>? accountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountName': ?accountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
    );
  }
}
