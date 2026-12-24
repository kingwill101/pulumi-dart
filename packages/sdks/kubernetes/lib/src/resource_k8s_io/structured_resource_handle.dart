// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'driver_allocation_result.dart';

/// StructuredResourceHandle is the in-tree representation of the allocation result.
class const StructuredResourceHandle({
  /// NodeName is the name of the node providing the necessary resources if the resources are local to a node.
  final pulumi.Input<String?>? nodeName,

  /// Results lists all allocated driver resources.
  required final pulumi.Input<List<DriverAllocationResult>> results,

  /// VendorClaimParameters are the per-claim configuration parameters from the resource claim parameters at the time that the claim was allocated.
  final pulumi.Input<dynamic>? vendorClaimParameters,

  /// VendorClassParameters are the per-claim configuration parameters from the resource class at the time that the claim was allocated.
  final pulumi.Input<dynamic>? vendorClassParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeName': ?nodeName,
      'results':
          pulumi.Input.mapInputValue<
            List<DriverAllocationResult>,
            List<Map<String, dynamic>>
          >(
            results,
            (value) =>
                pulumi.Input.encodeList<
                  DriverAllocationResult,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vendorClaimParameters': ?vendorClaimParameters,
      'vendorClassParameters': ?vendorClassParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeName: pulumi.decodeOptionalInput(
        map['nodeName'],
        pulumi.decodeString,
      ),
      results: pulumi.decodeInput(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, DriverAllocationResult.fromMap),
      ),
      vendorClaimParameters: pulumi.decodeOptionalInput(
        map['vendorClaimParameters'],
        (value) => value,
      ),
      vendorClassParameters: pulumi.decodeOptionalInput(
        map['vendorClassParameters'],
        (value) => value,
      ),
    );
  }
}
