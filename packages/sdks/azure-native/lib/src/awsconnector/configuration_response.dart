// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Configuration
class const ConfigurationResponse({
  /// &lt;p&gt;The classification within a configuration.&lt;/p&gt;
  final pulumi.Input<String?>? classification,

  /// &lt;p&gt;A list of additional configurations to apply within a configuration object.&lt;/p&gt;
  final pulumi.Input<List<ConfigurationResponse>?>? configurations,

  /// &lt;p&gt;A set of properties specified within a configuration classification.&lt;/p&gt;
  final pulumi.Input<Map<String, String>?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classification': ?classification,
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'properties': ?properties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classification: pulumi.decodeOptionalInput(
        map['classification'],
        pulumi.decodeString,
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigurationResponse.fromMap),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
