// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// Contains the DDoS protection settings of the public IP.
class const DdosSettings({
  /// The DDoS protection plan associated with the public IP. Can only be set if ProtectionMode is Enabled
  final pulumi.Input<SubResource?>? ddosProtectionPlan,

  /// The DDoS protection mode of the public IP
  final pulumi.Input<dynamic>? protectionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ddosProtectionPlan':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(ddosProtectionPlan, (value) => value.toMap()),
      'protectionMode': ?protectionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ddosProtectionPlan: pulumi.decodeOptionalObjectInput(
        map['ddosProtectionPlan'],
        SubResource.fromMap,
      ),
      protectionMode: pulumi.decodeOptionalInput(
        map['protectionMode'],
        (value) => value,
      ),
    );
  }
}
