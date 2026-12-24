// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPackagesPackage({
  /// Client specified annotations.
  required final pulumi.Input<Map<String, String>> annotations,

  /// The time, as a RFC 3339 string, this package was created.
  required final pulumi.Input<String> createTime,

  /// The display name of the package.
  required final pulumi.Input<String> displayName,

  /// The name of the package, for example: `projects/p1/locations/us-central1/repositories/repo1/packages/pkg1`. If the package ID part contains slashes, the slashes are escaped.
  required final pulumi.Input<String> name,

  /// The time, as a RFC 3339 string, this package was last updated. This includes publishing a new version of the package.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': annotations,
      'createTime': createTime,
      'displayName': displayName,
      'name': name,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
