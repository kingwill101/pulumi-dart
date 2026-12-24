// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for servers Arc auto provisioning for a given environment
class const ArcAutoProvisioningConfigurationResponse({
  /// Optional Arc private link scope resource id to link the Arc agent
  final pulumi.Input<String?>? privateLinkScope,

  /// Optional HTTP proxy endpoint to use for the Arc agent
  final pulumi.Input<String?>? proxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateLinkScope': ?privateLinkScope,
      'proxy': ?proxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateLinkScope: pulumi.decodeOptionalInput(
        map['privateLinkScope'],
        pulumi.decodeString,
      ),
      proxy: pulumi.decodeOptionalInput(map['proxy'], pulumi.decodeString),
    );
  }
}
