// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SQuotaAdjusterSettings resources.
class const SQuotaAdjusterSettingsState({
  /// (Deprecated)
  /// The resource container that determines if the quota adjuster is set for this project.
  /// Expect this field to be empty currently.
  final pulumi.Input<String?>? effectiveContainer,

  /// (Deprecated)
  /// Based on the effective container`s setting above, determines Whether this resource container has the quota adjuster enabled.
  /// Expect this field to be empty currently.
  final pulumi.Input<String?>? effectiveEnablement,

  /// Required. The configured value of the enablement at the given resource.
  /// Possible values are: `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? enablement,

  /// Indicates whether the setting is inherited or explicitly specified.
  final pulumi.Input<bool?>? inherited,

  /// The resource container from which the setting is inherited. This refers to the  nearest ancestor with enablement set (either ENABLED or DISABLED).
  /// The value can be `organizations/{organization_id}`, `folders/{folder_id}`, or can be `default` if no ancestor exists with enablement set.
  /// The value will be empty when `enablement` is specified on this resource container.
  final pulumi.Input<String?>? inheritedFrom,

  /// The parent of the quota preference. Allowed parent format is "projects/[project-id / number]".
  final pulumi.Input<String?>? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveContainer': ?effectiveContainer,
      'effectiveEnablement': ?effectiveEnablement,
      'enablement': ?enablement,
      'inherited': ?inherited,
      'inheritedFrom': ?inheritedFrom,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveContainer: pulumi.decodeOptionalInput(
        map['effectiveContainer'],
        pulumi.decodeString,
      ),
      effectiveEnablement: pulumi.decodeOptionalInput(
        map['effectiveEnablement'],
        pulumi.decodeString,
      ),
      enablement: pulumi.decodeOptionalInput(
        map['enablement'],
        pulumi.decodeString,
      ),
      inherited: pulumi.decodeOptionalInput(
        map['inherited'],
        pulumi.decodeBool,
      ),
      inheritedFrom: pulumi.decodeOptionalInput(
        map['inheritedFrom'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
    );
  }
}
