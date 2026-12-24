import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The action to be taken with regards to install/update/remove of the gallery application in the event of a reboot.
enum GalleryApplicationScriptRebootBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  rerun("Rerun");

  static GalleryApplicationScriptRebootBehavior fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "Rerun" => .rerun,
        _ => throw ArgumentError(
          'Unknown GalleryApplicationScriptRebootBehavior value: $value',
        ),
      };
}
