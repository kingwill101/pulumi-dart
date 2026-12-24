// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listStorageAccountServiceSAS.
class const ListStorageAccountServiceSASResult({
  /// List service SAS credentials of specific resource.
  final String? serviceSasToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceSasToken': ?serviceSasToken};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceSasToken: pulumi.decodeOptional(
        map['serviceSasToken'],
        pulumi.decodeString,
      ),
    );
  }
}
