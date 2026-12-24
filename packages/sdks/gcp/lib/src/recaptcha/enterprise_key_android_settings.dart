// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseKeyAndroidSettings({
  /// If set to true, it means allowedPackageNames will not be enforced.
  final pulumi.Input<bool?>? allowAllPackageNames,

  /// Android package names of apps allowed to use the key. Example: 'com.companyname.appname'
  final pulumi.Input<List<String>?>? allowedPackageNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAllPackageNames': ?allowAllPackageNames,
      'allowedPackageNames': ?allowedPackageNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAllPackageNames: pulumi.decodeOptionalInput(
        map['allowAllPackageNames'],
        pulumi.decodeBool,
      ),
      allowedPackageNames: pulumi.decodeOptionalInput(
        map['allowedPackageNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
