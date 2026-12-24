// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentConfigNodeConfigTrafficRoutingConfig({
  /// Traffic routing mode for Cloud Run functions. Possible values: ["DIRECT", "VIA_NETWORK_ATTACHMENT"]
  final pulumi.Input<String?>? cloudRunFunctionsRouting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRunFunctionsRouting': ?cloudRunFunctionsRouting,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRunFunctionsRouting: pulumi.decodeOptionalInput(
        map['cloudRunFunctionsRouting'],
        pulumi.decodeString,
      ),
    );
  }
}
