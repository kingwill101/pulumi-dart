// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Contains the DDoS protection settings of the public IP.
class const DdosSettingsInterfaceEndpointResponse({
  /// The DDoS custom policy associated with the public IP.
  final pulumi.Input<SubResourceResponse?>? ddosCustomPolicy,

  /// The DDoS protection policy customizability of the public IP. Only standard coverage will have the ability to be customized.
  final pulumi.Input<String?>? protectionCoverage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ddosCustomPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(ddosCustomPolicy, (value) => value.toMap()),
      'protectionCoverage': ?protectionCoverage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ddosCustomPolicy: pulumi.decodeOptionalObjectInput(
        map['ddosCustomPolicy'],
        SubResourceResponse.fromMap,
      ),
      protectionCoverage: pulumi.decodeOptionalInput(
        map['protectionCoverage'],
        pulumi.decodeString,
      ),
    );
  }
}
