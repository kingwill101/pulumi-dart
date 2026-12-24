// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FilesSynchronizationConfigurationExpirationDataRule({
  /// Number of days after last access before expiring data.
  required final pulumi.Input<int> daysAfterLastAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'daysAfterLastAccess': daysAfterLastAccess};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysAfterLastAccess: pulumi.decodeInput(
        map['daysAfterLastAccess'],
        pulumi.decodeInt,
      ),
    );
  }
}
