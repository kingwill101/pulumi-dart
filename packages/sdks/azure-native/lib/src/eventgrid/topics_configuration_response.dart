// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_domain_configuration_response.dart';

/// Properties of the Topics Configuration.
class const TopicsConfigurationResponse({
  /// List of custom domain configurations for the namespace.
  final pulumi.Input<List<CustomDomainConfigurationResponse>?>? customDomains,

  /// The hostname for the topics configuration. This is a read-only property.
  required final pulumi.Input<String> hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDomains':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomainConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            customDomains,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDomainConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostname': hostname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDomains: pulumi.decodeOptionalInput(
        map['customDomains'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomDomainConfigurationResponse.fromMap,
        ),
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
    );
  }
}
