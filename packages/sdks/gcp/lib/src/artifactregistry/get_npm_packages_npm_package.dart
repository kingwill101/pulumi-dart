// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNpmPackagesNpmPackage({
  /// The time, as a RFC 3339 string, this package was created.
  required final pulumi.Input<String> createTime,

  /// The fully qualified name of the fetched package.  This name has the form: `projects/{{project}}/locations/{{location}}/repository/{{repository_id}}/npmPackages/{{npmPackage}}`. For example, `projects/example-project/locations/us-central1/repository/example-repo/npmPackages/my-test-package:0.0.1`
  required final pulumi.Input<String> name,

  /// Extracted short name of the package (last part of `name`, without version). For example, from `.../my-test-package:0.0.1` → `my-test-package`.
  required final pulumi.Input<String> packageName,

  /// The tags associated with the Npm package.
  required final pulumi.Input<List<String>> tags,

  /// The time, as a RFC 3339 string, this package was updated.
  required final pulumi.Input<String> updateTime,

  /// Version of this package.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'name': name,
      'packageName': packageName,
      'tags': tags,
      'updateTime': updateTime,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packageName: pulumi.decodeInput(map['packageName'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
