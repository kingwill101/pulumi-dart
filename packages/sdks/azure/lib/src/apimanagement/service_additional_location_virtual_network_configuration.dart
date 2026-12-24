// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceAdditionalLocationVirtualNetworkConfiguration({
  /// The id of the subnet that will be used for the API Management.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnetId': subnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
