// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Android app information.
class const AndroidAppInfo({
  /// The name of the app. Optional
  final pulumi.Input<String?>? name,

  /// The package name of the app. Required.
  final pulumi.Input<String?>? packageName,

  /// The internal version code of the app. Optional.
  final pulumi.Input<String?>? versionCode,

  /// The version name of the app. Optional.
  final pulumi.Input<String?>? versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'packageName': ?packageName,
      'versionCode': ?versionCode,
      'versionName': ?versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packageName: pulumi.decodeOptionalInput(
        map['packageName'],
        pulumi.decodeString,
      ),
      versionCode: pulumi.decodeOptionalInput(
        map['versionCode'],
        pulumi.decodeString,
      ),
      versionName: pulumi.decodeOptionalInput(
        map['versionName'],
        pulumi.decodeString,
      ),
    );
  }
}
