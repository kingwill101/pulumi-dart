// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The UiConfig for 'Customizable' connector definition kind.
class const CustomizableConnectionsConfigResponse({
  /// Gets or sets the template name. The template includes ARM templates that can be created by the connector, usually it will be the dataConnectors ARM templates.
  required final pulumi.Input<String> templateSpecName,

  /// Gets or sets the template version.
  required final pulumi.Input<String> templateSpecVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'templateSpecName': templateSpecName,
      'templateSpecVersion': templateSpecVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      templateSpecName: pulumi.decodeInput(
        map['templateSpecName'],
        pulumi.decodeString,
      ),
      templateSpecVersion: pulumi.decodeInput(
        map['templateSpecVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
