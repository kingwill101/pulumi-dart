// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProductDataAssetAccessGroupConfig({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> accessGroup,

  /// IAM roles granted on the resource.
  final pulumi.Input<List<String>?>? iamRoles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessGroup': accessGroup, 'iamRoles': ?iamRoles};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessGroup: pulumi.decodeInput(map['accessGroup'], pulumi.decodeString),
      iamRoles: pulumi.decodeOptionalInput(
        map['iamRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
