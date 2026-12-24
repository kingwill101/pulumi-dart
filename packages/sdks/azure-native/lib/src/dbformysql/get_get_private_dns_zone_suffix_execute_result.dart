// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGetPrivateDnsZoneSuffixExecute.
class const GetGetPrivateDnsZoneSuffixExecuteResult({
  /// Represents the private DNS zone suffix.
  final String? privateDnsZoneSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'privateDnsZoneSuffix': ?privateDnsZoneSuffix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateDnsZoneSuffix: pulumi.decodeOptional(
        map['privateDnsZoneSuffix'],
        pulumi.decodeString,
      ),
    );
  }
}
