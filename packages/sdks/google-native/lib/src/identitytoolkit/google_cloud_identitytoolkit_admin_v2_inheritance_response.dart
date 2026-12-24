// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings that the tenants will inherit from project level.
class const GoogleCloudIdentitytoolkitAdminV2InheritanceResponse({
  /// Whether to allow the tenant to inherit custom domains, email templates, and custom SMTP settings. If true, email sent from tenant will follow the project level email sending configurations. If false (by default), emails will go with the default settings with no customizations.
  required final pulumi.Input<bool> emailSendingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'emailSendingConfig': emailSendingConfig};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailSendingConfig: pulumi.decodeInput(
        map['emailSendingConfig'],
        pulumi.decodeBool,
      ),
    );
  }
}
