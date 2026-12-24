// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcIpamResourceDiscoveryOrganizationalUnitExclusion({
  /// AWS Organizations entity path. Build the path for the OU(s) using AWS Organizations IDs separated by a `/`. Include all child OUs by ending the path with `/*`.
  required final pulumi.Input<String> organizationsEntityPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationsEntityPath': organizationsEntityPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationsEntityPath: pulumi.decodeInput(
        map['organizationsEntityPath'],
        pulumi.decodeString,
      ),
    );
  }
}
