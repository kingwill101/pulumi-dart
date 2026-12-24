import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of package manager that can be used to install this package. If a system does not have the package manager, the package is not installed or removed no error message is returned. By default, or if you specify `ANY`, the agent attempts to install and remove this package using the default package manager. This is useful when creating a policy that applies to different types of systems. The default behavior is ANY.
enum PackageManager(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managerUnspecified("MANAGER_UNSPECIFIED"),
  any("ANY"),
  apt("APT"),
  yum("YUM"),
  zypper("ZYPPER"),
  goo("GOO");

  static PackageManager fromValue(String value) => switch (value) {
    "MANAGER_UNSPECIFIED" => .managerUnspecified,
    "ANY" => .any,
    "APT" => .apt,
    "YUM" => .yum,
    "ZYPPER" => .zypper,
    "GOO" => .goo,
    _ => throw ArgumentError('Unknown PackageManager value: $value'),
  };
}
