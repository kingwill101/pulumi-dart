// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Contains the DDoS protection settings of the public IP.
class const DdosSettingsResponse({
  /// The DDoS protection plan associated with the public IP. Can only be set if ProtectionMode is Enabled
  final pulumi.Input<SubResourceResponse?>? ddosProtectionPlan,

  /// The DDoS protection mode of the public IP
  final pulumi.Input<String?>? protectionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ddosProtectionPlan':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(ddosProtectionPlan, (value) => value.toMap()),
      'protectionMode': ?protectionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ddosProtectionPlan: pulumi.decodeOptionalObjectInput(
        map['ddosProtectionPlan'],
        SubResourceResponse.fromMap,
      ),
      protectionMode: pulumi.decodeOptionalInput(
        map['protectionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
