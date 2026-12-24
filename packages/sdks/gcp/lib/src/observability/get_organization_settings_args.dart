// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_observability_get_organization_settings_get_organization_settings_args_doc}
/// Arguments for getOrganizationSettings.
/// {@endtemplate}
/// {@macro pulumi_observability_get_organization_settings_get_organization_settings_args_doc}
class const GetOrganizationSettingsArgs({
  /// The location of the settings.
  required final pulumi.Input<String> location,

  /// The organization for which to retrieve settings.
  required final pulumi.Input<String> organization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'organization': organization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
    );
  }
}
