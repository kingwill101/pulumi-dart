// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DirectoryBucketAccessPointScopeScope({
  /// You can specify a list of API operations as permissions for the access point.
  final pulumi.Input<List<String>?>? permissions,

  /// You can specify a list of prefixes, but the total length of characters of all prefixes must be less than 256 bytes.
  final pulumi.Input<List<String>?>? prefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissions': ?permissions,
      'prefixes': ?prefixes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefixes: pulumi.decodeOptionalInput(
        map['prefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
