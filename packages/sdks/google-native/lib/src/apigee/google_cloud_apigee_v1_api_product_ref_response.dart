// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudApigeeV1ApiProductRefResponse({
  /// Name of the API product.
  required final pulumi.Input<String> apiproduct,

  /// Status of the API product. Valid values are `approved` or `revoked`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiproduct': apiproduct, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiproduct: pulumi.decodeInput(map['apiproduct'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
