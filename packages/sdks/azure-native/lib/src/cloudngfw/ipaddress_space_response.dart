// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Address Space
class const IPAddressSpaceResponse({
  /// Address Space
  final pulumi.Input<String?>? addressSpace,

  /// Resource Id
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpace': ?addressSpace,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpace: pulumi.decodeOptionalInput(
        map['addressSpace'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
