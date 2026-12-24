// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeters_service_perimeter_status_vpc_accessible_services_allowed_service_pattern_modifier_add_request_header.dart';

class const ServicePerimetersServicePerimeterStatusVpcAccessibleServicesAllowedServicePatternModifier({
  /// Adds additional HTTP request headers.
  /// Structure is documented below.
  final pulumi.Input<
    ServicePerimetersServicePerimeterStatusVpcAccessibleServicesAllowedServicePatternModifierAddRequestHeader?
  >?
  addRequestHeader,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addRequestHeader':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePerimetersServicePerimeterStatusVpcAccessibleServicesAllowedServicePatternModifierAddRequestHeader,
            Map<String, dynamic>
          >(addRequestHeader, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addRequestHeader: pulumi.decodeOptionalObjectInput(
        map['addRequestHeader'],
        ServicePerimetersServicePerimeterStatusVpcAccessibleServicesAllowedServicePatternModifierAddRequestHeader
            .fromMap,
      ),
    );
  }
}
