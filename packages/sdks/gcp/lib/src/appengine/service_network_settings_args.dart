// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_network_settings_network_settings.dart';

/// {@template pulumi_appengine_service_network_settings_service_network_settings_args_doc}
/// The set of arguments for ServiceNetworkSettings.
/// {@endtemplate}
/// {@macro pulumi_appengine_service_network_settings_service_network_settings_args_doc}
class const ServiceNetworkSettingsArgs({
  /// Ingress settings for this service. Will apply to all versions.
  /// Structure is documented below.
  required final pulumi.Input<ServiceNetworkSettingsNetworkSettings>
  networkSettings,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The name of the service these settings apply to.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkSettings':
          pulumi.Input.mapInputValue<
            ServiceNetworkSettingsNetworkSettings,
            Map<String, dynamic>
          >(networkSettings, (value) => value.toMap()),
      'project': ?project,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkSettings: pulumi.decodeObjectInput(
        map['networkSettings'],
        ServiceNetworkSettingsNetworkSettings.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
