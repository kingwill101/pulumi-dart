// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition and properties of virtual network to which Azure-SSIS integration runtime will join.
class const IntegrationRuntimeCustomerVirtualNetworkResponse({
  /// The ID of subnet to which Azure-SSIS integration runtime will join.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnetId': ?subnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
