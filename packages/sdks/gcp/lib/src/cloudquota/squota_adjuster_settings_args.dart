// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudquota_s_quota_adjuster_settings_squota_adjuster_settings_args_doc}
/// The set of arguments for SQuotaAdjusterSettings.
/// {@endtemplate}
/// {@macro pulumi_cloudquota_s_quota_adjuster_settings_squota_adjuster_settings_args_doc}
class const SQuotaAdjusterSettingsArgs({
  /// Required. The configured value of the enablement at the given resource.
  /// Possible values are: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> enablement,

  /// The parent of the quota preference. Allowed parent format is "projects/[project-id / number]".
  final pulumi.Input<String?>? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enablement': enablement, 'parent': ?parent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablement: pulumi.decodeInput(map['enablement'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
    );
  }
}
