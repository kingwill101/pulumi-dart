// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_settings_endpoint_control_policy.dart';

/// {@template pulumi_ces_security_settings_security_settings_args_doc}
/// The set of arguments for SecuritySettings.
/// {@endtemplate}
/// {@macro pulumi_ces_security_settings_security_settings_args_doc}
class const SecuritySettingsArgs({
  /// Optional. Endpoint control related settings.
  /// Structure is documented below.
  final pulumi.Input<SecuritySettingsEndpointControlPolicy?>?
  endpointControlPolicy,

  /// The location of the security settings.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointControlPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SecuritySettingsEndpointControlPolicy,
            Map<String, dynamic>
          >(endpointControlPolicy, (value) => value.toMap()),
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointControlPolicy: pulumi.decodeOptionalObjectInput(
        map['endpointControlPolicy'],
        SecuritySettingsEndpointControlPolicy.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
