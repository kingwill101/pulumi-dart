// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GdcServiceInstanceGdceCluster({
  /// Gdce cluster resource id.
  required final pulumi.Input<String> gdceCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gdceCluster': gdceCluster};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gdceCluster: pulumi.decodeInput(map['gdceCluster'], pulumi.decodeString),
    );
  }
}
