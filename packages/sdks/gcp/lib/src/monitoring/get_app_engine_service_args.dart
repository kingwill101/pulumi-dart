// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_get_app_engine_service_get_app_engine_service_args_doc}
/// Arguments for getAppEngineService.
/// {@endtemplate}
/// {@macro pulumi_monitoring_get_app_engine_service_get_app_engine_service_args_doc}
class const GetAppEngineServiceArgs({
  /// The ID of the App Engine module underlying this
  /// service. Corresponds to the moduleId resource label in the [gaeApp](https://cloud.google.com/monitoring/api/resources#tag_gae_app) monitored resource, or the service/module name.
  ///
  /// - - -
  ///
  /// Other optional fields include:
  required final pulumi.Input<String> moduleId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'moduleId': moduleId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      moduleId: pulumi.decodeInput(map['moduleId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
