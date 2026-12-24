// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_domain_configuration.dart';

/// Properties of the Topics Configuration.
class const TopicsConfiguration({
  /// List of custom domain configurations for the namespace.
  final pulumi.Input<List<CustomDomainConfiguration>?>? customDomains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDomains':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomainConfiguration>,
            List<Map<String, dynamic>>
          >(
            customDomains,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDomainConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDomains: pulumi.decodeOptionalInput(
        map['customDomains'],
        (value) =>
            pulumi.decodeObjectList(value, CustomDomainConfiguration.fromMap),
      ),
    );
  }
}
