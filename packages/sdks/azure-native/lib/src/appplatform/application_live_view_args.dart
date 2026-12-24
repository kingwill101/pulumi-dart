// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_application_live_view_args_doc}
/// The set of arguments for ApplicationLiveView.
/// {@endtemplate}
/// {@macro pulumi_appplatform_application_live_view_args_doc}
class const ApplicationLiveViewArgs({
  /// The name of Application Live View.
  final pulumi.Input<String?>? applicationLiveViewName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLiveViewName': ?applicationLiveViewName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLiveViewName: pulumi.decodeOptionalInput(
        map['applicationLiveViewName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
