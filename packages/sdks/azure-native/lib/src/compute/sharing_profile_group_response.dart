// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Group of the gallery sharing profile
class const SharingProfileGroupResponse({
  /// A list of subscription/tenant ids the gallery is aimed to be shared to.
  final pulumi.Input<List<String>?>? ids,

  /// This property allows you to specify the type of sharing group. Possible values are: **Subscriptions,** **AADTenants.**
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ids': ?ids, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ids: pulumi.decodeOptionalInput(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
