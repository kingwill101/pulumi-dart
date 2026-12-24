// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_organization_security_health_analytics_custom_module_custom_config_custom_output_property.dart';

class const ManagementOrganizationSecurityHealthAnalyticsCustomModuleCustomConfigCustomOutput({
  /// A list of custom output properties to add to the finding.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ManagementOrganizationSecurityHealthAnalyticsCustomModuleCustomConfigCustomOutputProperty
    >?
  >?
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ManagementOrganizationSecurityHealthAnalyticsCustomModuleCustomConfigCustomOutputProperty
            >,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  ManagementOrganizationSecurityHealthAnalyticsCustomModuleCustomConfigCustomOutputProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagementOrganizationSecurityHealthAnalyticsCustomModuleCustomConfigCustomOutputProperty
              .fromMap,
        ),
      ),
    );
  }
}
