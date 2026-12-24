// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contact Profile third-party partner configuration.
class const ContactProfileThirdPartyConfigurationResponse({
  /// Name of string referencing the configuration describing contact set-up for a particular mission. Expected values are those which have been created in collaboration with the partner network.
  required final pulumi.Input<String> missionConfiguration,

  /// Name of the third-party provider.
  required final pulumi.Input<String> providerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'missionConfiguration': missionConfiguration,
      'providerName': providerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      missionConfiguration: pulumi.decodeInput(
        map['missionConfiguration'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeInput(
        map['providerName'],
        pulumi.decodeString,
      ),
    );
  }
}
