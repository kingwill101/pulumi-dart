// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_resources_request.dart';

/// ResourceRequest is a request for resources from one particular driver.
class const ResourceRequest({
  /// NamedResources describes a request for resources with the named resources model.
  final pulumi.Input<NamedResourcesRequest?>? namedResources,

  /// VendorParameters are arbitrary setup parameters for the requested resource. They are ignored while allocating a claim.
  final pulumi.Input<dynamic>? vendorParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namedResources':
          ?pulumi.Input.mapOptionalInputValue<
            NamedResourcesRequest,
            Map<String, dynamic>
          >(namedResources, (value) => value.toMap()),
      'vendorParameters': ?vendorParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namedResources: pulumi.decodeOptionalObjectInput(
        map['namedResources'],
        NamedResourcesRequest.fromMap,
      ),
      vendorParameters: pulumi.decodeOptionalInput(
        map['vendorParameters'],
        (value) => value,
      ),
    );
  }
}
