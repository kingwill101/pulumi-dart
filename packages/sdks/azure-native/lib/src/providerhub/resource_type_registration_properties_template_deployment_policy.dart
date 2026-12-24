// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The template deployment policy.
class const ResourceTypeRegistrationPropertiesTemplateDeploymentPolicy({
  /// The capabilities.
  required final pulumi.Input<dynamic> capabilities,

  /// The preflight notifications.
  final pulumi.Input<dynamic>? preflightNotifications,

  /// The preflight options.
  required final pulumi.Input<dynamic> preflightOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': capabilities,
      'preflightNotifications': ?preflightNotifications,
      'preflightOptions': preflightOptions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeInput(map['capabilities'], (value) => value),
      preflightNotifications: pulumi.decodeOptionalInput(
        map['preflightNotifications'],
        (value) => value,
      ),
      preflightOptions: pulumi.decodeInput(
        map['preflightOptions'],
        (value) => value,
      ),
    );
  }
}
