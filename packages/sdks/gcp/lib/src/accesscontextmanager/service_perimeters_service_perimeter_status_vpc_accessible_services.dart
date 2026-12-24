// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeters_service_perimeter_status_vpc_accessible_services_allowed_service_pattern.dart';

class const ServicePerimetersServicePerimeterStatusVpcAccessibleServices({
  /// Specifies which Google services are allowed to be accessed from
  /// VPC networks in the service perimeter.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ServicePerimetersServicePerimeterStatusVpcAccessibleServicesAllowedServicePattern
    >?
  >?
  allowedServicePatterns,

  /// The list of APIs usable within the Service Perimeter.
  /// Must be empty unless `enableRestriction` is True.
  final pulumi.Input<List<String>?>? allowedServices,

  /// Whether to restrict API calls within the Service Perimeter to the
  /// list of APIs specified in 'allowedServices'.
  final pulumi.Input<bool?>? enableRestriction,

  /// Defines the enforcement scopes of service patterns.
  /// Each value may be one of: `GOOGLE_APIS_VIA_PRIVATE_PATH`.
  final pulumi.Input<List<String>?>? servicePatternsEnforcementScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedServicePatterns':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ServicePerimetersServicePerimeterStatusVpcAccessibleServicesAllowedServicePattern
            >,
            List<Map<String, dynamic>>
          >(
            allowedServicePatterns,
            (value) =>
                pulumi.Input.encodeList<
                  ServicePerimetersServicePerimeterStatusVpcAccessibleServicesAllowedServicePattern,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'allowedServices': ?allowedServices,
      'enableRestriction': ?enableRestriction,
      'servicePatternsEnforcementScopes': ?servicePatternsEnforcementScopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedServicePatterns: pulumi.decodeOptionalInput(
        map['allowedServicePatterns'],
        (value) => pulumi.decodeObjectList(
          value,
          ServicePerimetersServicePerimeterStatusVpcAccessibleServicesAllowedServicePattern
              .fromMap,
        ),
      ),
      allowedServices: pulumi.decodeOptionalInput(
        map['allowedServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableRestriction: pulumi.decodeOptionalInput(
        map['enableRestriction'],
        pulumi.decodeBool,
      ),
      servicePatternsEnforcementScopes: pulumi.decodeOptionalInput(
        map['servicePatternsEnforcementScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
