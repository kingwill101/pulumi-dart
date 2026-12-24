// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apm_properties.dart';

/// {@template pulumi_appplatform_apm_args_doc}
/// The set of arguments for Apm.
/// {@endtemplate}
/// {@macro pulumi_appplatform_apm_args_doc}
class const ApmArgs({
  /// The name of the APM
  final pulumi.Input<String?>? apmName,

  /// Properties of an APM
  final pulumi.Input<ApmProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apmName': ?apmName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ApmProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apmName: pulumi.decodeOptionalInput(map['apmName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ApmProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
