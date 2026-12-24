// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Android app information.
class const AndroidAppInfoResponse({
  /// The name of the app. Optional
  required final pulumi.Input<String> name,

  /// The package name of the app. Required.
  required final pulumi.Input<String> packageName,

  /// The internal version code of the app. Optional.
  required final pulumi.Input<String> versionCode,

  /// The version name of the app. Optional.
  required final pulumi.Input<String> versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'packageName': packageName,
      'versionCode': versionCode,
      'versionName': versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packageName: pulumi.decodeInput(map['packageName'], pulumi.decodeString),
      versionCode: pulumi.decodeInput(map['versionCode'], pulumi.decodeString),
      versionName: pulumi.decodeInput(map['versionName'], pulumi.decodeString),
    );
  }
}
