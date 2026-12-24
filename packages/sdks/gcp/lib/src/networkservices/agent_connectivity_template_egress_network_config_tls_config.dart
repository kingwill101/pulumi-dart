// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentConnectivityTemplateEgressNetworkConfigTlsConfig({
  /// Defines whether additional roots should be trusted.
  /// Possible values are: `NO_ADDITIONAL_ROOTS`, `PUBLICLY_TRUSTED_ROOTS`.
  required final pulumi.Input<String> additionalRoots,

  /// The trust config resource name.
  /// Format: projects/{project}/locations/{location}/trustConfigs/{trust_config}
  final pulumi.Input<String?>? trustConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalRoots': additionalRoots,
      'trustConfig': ?trustConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalRoots: pulumi.decodeInput(
        map['additionalRoots'],
        pulumi.decodeString,
      ),
      trustConfig: pulumi.decodeOptionalInput(
        map['trustConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
