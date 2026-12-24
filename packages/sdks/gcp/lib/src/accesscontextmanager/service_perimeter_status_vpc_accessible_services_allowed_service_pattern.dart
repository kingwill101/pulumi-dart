// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeter_status_vpc_accessible_services_allowed_service_pattern_modifier.dart';

class const ServicePerimeterStatusVpcAccessibleServicesAllowedServicePattern({
  /// Modifiers to apply to the requests that match the URL pattern.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ServicePerimeterStatusVpcAccessibleServicesAllowedServicePatternModifier
    >?
  >?
  modifiers,

  /// URL pattern to allow.
  final pulumi.Input<String?>? pattern,

  /// Supported service to allow.
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ServicePerimeterStatusVpcAccessibleServicesAllowedServicePatternModifier
            >,
            List<Map<String, dynamic>>
          >(
            modifiers,
            (value) =>
                pulumi.Input.encodeList<
                  ServicePerimeterStatusVpcAccessibleServicesAllowedServicePatternModifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pattern': ?pattern,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modifiers: pulumi.decodeOptionalInput(
        map['modifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          ServicePerimeterStatusVpcAccessibleServicesAllowedServicePatternModifier
              .fromMap,
        ),
      ),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
