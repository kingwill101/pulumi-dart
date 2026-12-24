// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The service endpoint properties.
class const ServiceEndpointResponse({
  /// A list of locations.
  final pulumi.Input<List<String>?>? locations,

  /// The type of the endpoint service.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'locations': ?locations, 'service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
