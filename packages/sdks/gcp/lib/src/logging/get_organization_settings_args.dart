// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_get_organization_settings_get_organization_settings_args_doc}
/// Arguments for getOrganizationSettings.
/// {@endtemplate}
/// {@macro pulumi_logging_get_organization_settings_get_organization_settings_args_doc}
class const GetOrganizationSettingsArgs({
  /// The ID of the organization for which to retrieve settings.
  required final pulumi.Input<String> organization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'organization': organization};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
    );
  }
}
