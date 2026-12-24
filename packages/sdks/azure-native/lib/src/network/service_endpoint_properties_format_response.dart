// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// The service endpoint properties.
class const ServiceEndpointPropertiesFormatResponse({
  /// A list of locations.
  final pulumi.Input<List<String>?>? locations,

  /// SubResource as network identifier.
  final pulumi.Input<SubResourceResponse?>? networkIdentifier,

  /// The provisioning state of the service endpoint resource.
  required final pulumi.Input<String> provisioningState,

  /// The type of the endpoint service.
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': ?locations,
      'networkIdentifier':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(networkIdentifier, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkIdentifier: pulumi.decodeOptionalObjectInput(
        map['networkIdentifier'],
        SubResourceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
