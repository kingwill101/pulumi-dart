// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Routing preference defines the type of network, either microsoft or internet routing to be used to deliver the user data, the default option is microsoft routing
class const RoutingPreferenceResponse({
  /// A boolean flag which indicates whether internet routing storage endpoints are to be published
  final pulumi.Input<bool?>? publishInternetEndpoints,

  /// A boolean flag which indicates whether microsoft routing storage endpoints are to be published
  final pulumi.Input<bool?>? publishMicrosoftEndpoints,

  /// Routing Choice defines the kind of network routing opted by the user.
  final pulumi.Input<String?>? routingChoice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publishInternetEndpoints': ?publishInternetEndpoints,
      'publishMicrosoftEndpoints': ?publishMicrosoftEndpoints,
      'routingChoice': ?routingChoice,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publishInternetEndpoints: pulumi.decodeOptionalInput(
        map['publishInternetEndpoints'],
        pulumi.decodeBool,
      ),
      publishMicrosoftEndpoints: pulumi.decodeOptionalInput(
        map['publishMicrosoftEndpoints'],
        pulumi.decodeBool,
      ),
      routingChoice: pulumi.decodeOptionalInput(
        map['routingChoice'],
        pulumi.decodeString,
      ),
    );
  }
}
