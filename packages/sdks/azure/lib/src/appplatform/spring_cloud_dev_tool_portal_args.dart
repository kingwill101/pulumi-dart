// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_dev_tool_portal_sso.dart';

/// {@template pulumi_appplatform_spring_cloud_dev_tool_portal_spring_cloud_dev_tool_portal_args_doc}
/// The set of arguments for SpringCloudDevToolPortal.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_dev_tool_portal_spring_cloud_dev_tool_portal_args_doc}
class const SpringCloudDevToolPortalArgs({
  /// Should the Accelerator plugin be enabled?
  final pulumi.Input<bool?>? applicationAcceleratorEnabled,

  /// Should the Application Live View be enabled?
  final pulumi.Input<bool?>? applicationLiveViewEnabled,

  /// The name which should be used for this Spring Cloud Dev Tool Portal. The only possible value is `default`. Changing this forces a new Spring Cloud Dev Tool Portal to be created.
  final pulumi.Input<String?>? name,

  /// Is public network access enabled?
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The ID of the Spring Cloud Service. Changing this forces a new Spring Cloud Dev Tool Portal to be created.
  required final pulumi.Input<String> springCloudServiceId,

  /// A `sso` block as defined below.
  final pulumi.Input<SpringCloudDevToolPortalSso?>? sso,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationAcceleratorEnabled': ?applicationAcceleratorEnabled,
      'applicationLiveViewEnabled': ?applicationLiveViewEnabled,
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'springCloudServiceId': springCloudServiceId,
      'sso':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudDevToolPortalSso,
            Map<String, dynamic>
          >(sso, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationAcceleratorEnabled: pulumi.decodeOptionalInput(
        map['applicationAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
      applicationLiveViewEnabled: pulumi.decodeOptionalInput(
        map['applicationLiveViewEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      springCloudServiceId: pulumi.decodeInput(
        map['springCloudServiceId'],
        pulumi.decodeString,
      ),
      sso: pulumi.decodeOptionalObjectInput(
        map['sso'],
        SpringCloudDevToolPortalSso.fromMap,
      ),
    );
  }
}
