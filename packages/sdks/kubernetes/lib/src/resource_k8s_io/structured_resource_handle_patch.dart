// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'driver_allocation_result_patch.dart';

/// StructuredResourceHandle is the in-tree representation of the allocation result.
class const StructuredResourceHandlePatch({
  /// NodeName is the name of the node providing the necessary resources if the resources are local to a node.
  final pulumi.Input<String?>? nodeName,

  /// Results lists all allocated driver resources.
  final pulumi.Input<List<DriverAllocationResultPatch>?>? results,

  /// VendorClaimParameters are the per-claim configuration parameters from the resource claim parameters at the time that the claim was allocated.
  final pulumi.Input<dynamic>? vendorClaimParameters,

  /// VendorClassParameters are the per-claim configuration parameters from the resource class at the time that the claim was allocated.
  final pulumi.Input<dynamic>? vendorClassParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeName': ?nodeName,
      'results':
          ?pulumi.Input.mapOptionalInputValue<
            List<DriverAllocationResultPatch>,
            List<Map<String, dynamic>>
          >(
            results,
            (value) =>
                pulumi.Input.encodeList<
                  DriverAllocationResultPatch,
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
      results: pulumi.decodeOptionalInput(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, DriverAllocationResultPatch.fromMap),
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
