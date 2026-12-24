// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_resources_allocation_result.dart';

/// DriverAllocationResult contains vendor parameters and the allocation result for one request.
class const DriverAllocationResult({
  /// NamedResources describes the allocation result when using the named resources model.
  final pulumi.Input<NamedResourcesAllocationResult?>? namedResources,

  /// VendorRequestParameters are the per-request configuration parameters from the time that the claim was allocated.
  final pulumi.Input<dynamic>? vendorRequestParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namedResources':
          ?pulumi.Input.mapOptionalInputValue<
            NamedResourcesAllocationResult,
            Map<String, dynamic>
          >(namedResources, (value) => value.toMap()),
      'vendorRequestParameters': ?vendorRequestParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namedResources: pulumi.decodeOptionalObjectInput(
        map['namedResources'],
        NamedResourcesAllocationResult.fromMap,
      ),
      vendorRequestParameters: pulumi.decodeOptionalInput(
        map['vendorRequestParameters'],
        (value) => value,
      ),
    );
  }
}
