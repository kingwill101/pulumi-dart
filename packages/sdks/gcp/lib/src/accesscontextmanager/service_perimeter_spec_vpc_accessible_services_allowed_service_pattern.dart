// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeter_spec_vpc_accessible_services_allowed_service_pattern_modifier.dart';

class const ServicePerimeterSpecVpcAccessibleServicesAllowedServicePattern({
  /// Modifiers to apply to the requests that match the URL pattern.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ServicePerimeterSpecVpcAccessibleServicesAllowedServicePatternModifier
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
              ServicePerimeterSpecVpcAccessibleServicesAllowedServicePatternModifier
            >,
            List<Map<String, dynamic>>
          >(
            modifiers,
            (value) =>
                pulumi.Input.encodeList<
                  ServicePerimeterSpecVpcAccessibleServicesAllowedServicePatternModifier,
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
          ServicePerimeterSpecVpcAccessibleServicesAllowedServicePatternModifier
              .fromMap,
        ),
      ),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
