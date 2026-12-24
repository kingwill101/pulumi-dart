// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_tool_portal_properties.dart';

/// {@template pulumi_appplatform_dev_tool_portal_args_doc}
/// The set of arguments for DevToolPortal.
/// {@endtemplate}
/// {@macro pulumi_appplatform_dev_tool_portal_args_doc}
class const DevToolPortalArgs({
  /// The name of Dev Tool Portal.
  final pulumi.Input<String?>? devToolPortalName,

  /// Dev Tool Portal properties payload
  final pulumi.Input<DevToolPortalProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devToolPortalName': ?devToolPortalName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DevToolPortalProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devToolPortalName: pulumi.decodeOptionalInput(
        map['devToolPortalName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DevToolPortalProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
