// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineContentConfigPermission({
  /// The permission that you want to give to the AWS user that you specified in `content_config_permissions.grantee`. Valid values are `Read`, `ReadAcp`, `WriteAcp` or `FullControl`.
  final pulumi.Input<List<String>?>? accesses,

  /// The AWS user or group that you want to have access to transcoded files and playlists.
  final pulumi.Input<String?>? grantee,

  /// Specify the type of value that appears in the `content_config_permissions.grantee` object. Valid values are `Canonical`, `Email` or `Group`.
  final pulumi.Input<String?>? granteeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accesses': ?accesses,
      'grantee': ?grantee,
      'granteeType': ?granteeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accesses: pulumi.decodeOptionalInput(
        map['accesses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      grantee: pulumi.decodeOptionalInput(map['grantee'], pulumi.decodeString),
      granteeType: pulumi.decodeOptionalInput(
        map['granteeType'],
        pulumi.decodeString,
      ),
    );
  }
}
