// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of SMB StorageClass
class const SmbStorageClassTypePropertiesResponse({
  /// Server domain
  final pulumi.Input<String?>? domain,

  /// Server password
  final pulumi.Input<String?>? password,

  /// SMB Source
  required final pulumi.Input<String> source,

  /// Sub directory under share. If the sub directory doesn't exist, driver will create it
  final pulumi.Input<String?>? subDir,

  /// Type of a storage class
  /// Expected value is 'SMB'.
  required final pulumi.Input<String> type,

  /// Server username
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'password': ?password,
      'source': source,
      'subDir': ?subDir,
      'type': type,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      subDir: pulumi.decodeOptionalInput(map['subDir'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
