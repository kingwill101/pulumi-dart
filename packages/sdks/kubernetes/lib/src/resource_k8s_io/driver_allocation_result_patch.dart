// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_resources_allocation_result_patch.dart';

/// DriverAllocationResult contains vendor parameters and the allocation result for one request.
class const DriverAllocationResultPatch({
  /// NamedResources describes the allocation result when using the named resources model.
  final pulumi.Input<NamedResourcesAllocationResultPatch?>? namedResources,

  /// VendorRequestParameters are the per-request configuration parameters from the time that the claim was allocated.
  final pulumi.Input<dynamic>? vendorRequestParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namedResources':
          ?pulumi.Input.mapOptionalInputValue<
            NamedResourcesAllocationResultPatch,
            Map<String, dynamic>
          >(namedResources, (value) => value.toMap()),
      'vendorRequestParameters': ?vendorRequestParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namedResources: pulumi.decodeOptionalObjectInput(
        map['namedResources'],
        NamedResourcesAllocationResultPatch.fromMap,
      ),
      vendorRequestParameters: pulumi.decodeOptionalInput(
        map['vendorRequestParameters'],
        (value) => value,
      ),
    );
  }
}
