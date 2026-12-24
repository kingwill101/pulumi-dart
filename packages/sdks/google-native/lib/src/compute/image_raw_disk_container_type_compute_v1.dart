import 'package:pulumi/pulumi.dart' as pulumi;

/// The format used to encode and transmit the block device, which should be TAR. This is just a container and transmission format and not a runtime format. Provided by the client when the disk image is created.
enum ImageRawDiskContainerTypeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tar("TAR");

  static ImageRawDiskContainerTypeComputeV1 fromValue(String value) =>
      switch (value) {
        "TAR" => .tar,
        _ => throw ArgumentError(
          'Unknown ImageRawDiskContainerTypeComputeV1 value: $value',
        ),
      };
}
