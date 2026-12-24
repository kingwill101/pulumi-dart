// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseKeyIosSettings({
  /// If set to true, it means allowedBundleIds will not be enforced.
  final pulumi.Input<bool?>? allowAllBundleIds,

  /// iOS bundle ids of apps allowed to use the key. Example: 'com.companyname.productname.appname'
  final pulumi.Input<List<String>?>? allowedBundleIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAllBundleIds': ?allowAllBundleIds,
      'allowedBundleIds': ?allowedBundleIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAllBundleIds: pulumi.decodeOptionalInput(
        map['allowAllBundleIds'],
        pulumi.decodeBool,
      ),
      allowedBundleIds: pulumi.decodeOptionalInput(
        map['allowedBundleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
