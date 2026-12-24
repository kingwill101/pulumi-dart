// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRequiredAmlFSSubnetsSize.
class const GetRequiredAmlFSSubnetsSizeResult({
  /// The number of available IP addresses that are required for the AML file system.
  final int? filesystemSubnetSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filesystemSubnetSize': ?filesystemSubnetSize};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filesystemSubnetSize: pulumi.decodeOptional(
        map['filesystemSubnetSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
