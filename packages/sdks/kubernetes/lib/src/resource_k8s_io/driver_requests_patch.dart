// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_request_patch.dart';

/// DriverRequests describes all resources that are needed from one particular driver.
class const DriverRequestsPatch({
  /// DriverName is the name used by the DRA driver kubelet plugin.
  final pulumi.Input<String?>? driverName,

  /// Requests describes all resources that are needed from the driver.
  final pulumi.Input<List<ResourceRequestPatch>?>? requests,

  /// VendorParameters are arbitrary setup parameters for all requests of the claim. They are ignored while allocating the claim.
  final pulumi.Input<dynamic>? vendorParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'driverName': ?driverName,
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceRequestPatch>,
            List<Map<String, dynamic>>
          >(
            requests,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceRequestPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vendorParameters': ?vendorParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driverName: pulumi.decodeOptionalInput(
        map['driverName'],
        pulumi.decodeString,
      ),
      requests: pulumi.decodeOptionalInput(
        map['requests'],
        (value) => pulumi.decodeObjectList(value, ResourceRequestPatch.fromMap),
      ),
      vendorParameters: pulumi.decodeOptionalInput(
        map['vendorParameters'],
        (value) => value,
      ),
    );
  }
}
