import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether to include the disk and what image to use. Possible values are: - source-image: to use the same image that was used to create the source instance's corresponding disk. Applicable to the boot disk and additional read-write disks. - source-image-family: to use the same image family that was used to create the source instance's corresponding disk. Applicable to the boot disk and additional read-write disks. - custom-image: to use a user-provided image url for disk creation. Applicable to the boot disk and additional read-write disks. - attach-read-only: to attach a read-only disk. Applicable to read-only disks. - do-not-include: to exclude a disk from the template. Applicable to additional read-write disks, local SSDs, and read-only disks.
enum DiskInstantiationConfigInstantiateFrom(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  attachReadOnly("ATTACH_READ_ONLY"),
  blank("BLANK"),
  customImage("CUSTOM_IMAGE"),
  default_("DEFAULT"),
  doNotInclude("DO_NOT_INCLUDE"),
  sourceImage("SOURCE_IMAGE"),
  sourceImageFamily("SOURCE_IMAGE_FAMILY");

  static DiskInstantiationConfigInstantiateFrom fromValue(String value) =>
      switch (value) {
        "ATTACH_READ_ONLY" => .attachReadOnly,
        "BLANK" => .blank,
        "CUSTOM_IMAGE" => .customImage,
        "DEFAULT" => .default_,
        "DO_NOT_INCLUDE" => .doNotInclude,
        "SOURCE_IMAGE" => .sourceImage,
        "SOURCE_IMAGE_FAMILY" => .sourceImageFamily,
        _ => throw ArgumentError(
          'Unknown DiskInstantiationConfigInstantiateFrom value: $value',
        ),
      };
}
