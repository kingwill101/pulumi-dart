// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multi_region_endpoint_details_routes_details.dart';

class const MultiRegionEndpointDetails({
  /// Secondary region route configuration. See `routesDetails` Block below.
  final pulumi.Input<MultiRegionEndpointDetailsRoutesDetails?>? routesDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'routesDetails':
          ?pulumi.Input.mapOptionalInputValue<
            MultiRegionEndpointDetailsRoutesDetails,
            Map<String, dynamic>
          >(routesDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      routesDetails: pulumi.decodeOptionalObjectInput(
        map['routesDetails'],
        MultiRegionEndpointDetailsRoutesDetails.fromMap,
      ),
    );
  }
}
