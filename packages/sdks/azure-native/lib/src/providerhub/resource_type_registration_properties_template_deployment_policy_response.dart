// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The template deployment policy.
class const ResourceTypeRegistrationPropertiesTemplateDeploymentPolicyResponse({
  /// The capabilities.
  required final pulumi.Input<String> capabilities,

  /// The preflight notifications.
  final pulumi.Input<String?>? preflightNotifications,

  /// The preflight options.
  required final pulumi.Input<String> preflightOptions,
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
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        pulumi.decodeString,
      ),
      preflightNotifications: pulumi.decodeOptionalInput(
        map['preflightNotifications'],
        pulumi.decodeString,
      ),
      preflightOptions: pulumi.decodeInput(
        map['preflightOptions'],
        pulumi.decodeString,
      ),
    );
  }
}
