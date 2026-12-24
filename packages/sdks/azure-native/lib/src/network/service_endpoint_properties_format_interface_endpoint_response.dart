// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The service endpoint properties.
class const ServiceEndpointPropertiesFormatInterfaceEndpointResponse({
  /// A list of locations.
  final pulumi.Input<List<String>?>? locations,

  /// The provisioning state of the resource.
  final pulumi.Input<String?>? provisioningState,

  /// The type of the endpoint service.
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': ?locations,
      'provisioningState': ?provisioningState,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
