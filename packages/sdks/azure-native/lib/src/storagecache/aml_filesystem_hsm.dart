// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_filesystem_hsm_settings.dart';

/// Hydration and archive settings and status
class const AmlFilesystemHsm({
  /// Specifies HSM settings of the AML file system.
  final pulumi.Input<AmlFilesystemHsmSettings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            AmlFilesystemHsmSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        AmlFilesystemHsmSettings.fromMap,
      ),
    );
  }
}
