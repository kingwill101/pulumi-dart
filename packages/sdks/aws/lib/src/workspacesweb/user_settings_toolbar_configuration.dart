// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserSettingsToolbarConfiguration({
  /// List of toolbar items to be hidden.
  final pulumi.Input<List<String>?>? hiddenToolbarItems,

  /// Maximum display resolution that is allowed for the session.
  final pulumi.Input<String?>? maxDisplayResolution,

  /// Type of toolbar displayed during the session.
  final pulumi.Input<String?>? toolbarType,

  /// Visual mode of the toolbar.
  final pulumi.Input<String?>? visualMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hiddenToolbarItems': ?hiddenToolbarItems,
      'maxDisplayResolution': ?maxDisplayResolution,
      'toolbarType': ?toolbarType,
      'visualMode': ?visualMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hiddenToolbarItems: pulumi.decodeOptionalInput(
        map['hiddenToolbarItems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxDisplayResolution: pulumi.decodeOptionalInput(
        map['maxDisplayResolution'],
        pulumi.decodeString,
      ),
      toolbarType: pulumi.decodeOptionalInput(
        map['toolbarType'],
        pulumi.decodeString,
      ),
      visualMode: pulumi.decodeOptionalInput(
        map['visualMode'],
        pulumi.decodeString,
      ),
    );
  }
}
