// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information regarding how the gateway should be exposed.
class const FrontendConfigurationResponse({
  /// The default hostname of the data-plane gateway to which requests can be sent. This is only applicable for API gateway with Standard SKU.
  required final pulumi.Input<String> defaultHostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'defaultHostname': defaultHostname};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultHostname: pulumi.decodeInput(
        map['defaultHostname'],
        pulumi.decodeString,
      ),
    );
  }
}
