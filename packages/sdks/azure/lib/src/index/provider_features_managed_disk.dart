// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesManagedDisk({
  final pulumi.Input<bool?>? expandWithoutDowntime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expandWithoutDowntime': ?expandWithoutDowntime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expandWithoutDowntime: pulumi.decodeOptionalInput(
        map['expandWithoutDowntime'],
        pulumi.decodeBool,
      ),
    );
  }
}
