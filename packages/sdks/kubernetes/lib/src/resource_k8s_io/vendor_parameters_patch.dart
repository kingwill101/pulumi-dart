// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VendorParameters are opaque parameters for one particular driver.
class const VendorParametersPatch({
  /// DriverName is the name used by the DRA driver kubelet plugin.
  final pulumi.Input<String?>? driverName,

  /// Parameters can be arbitrary setup parameters. They are ignored while allocating a claim.
  final pulumi.Input<dynamic>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'driverName': ?driverName,
      'parameters': ?parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driverName: pulumi.decodeOptionalInput(
        map['driverName'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => value,
      ),
    );
  }
}
