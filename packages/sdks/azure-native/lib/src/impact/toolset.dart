import 'package:pulumi/pulumi.dart' as pulumi;

/// Tool used to interact with Azure. SDK, AzPortal, etc.., Other
enum Toolset(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  terraform("Terraform"),
  puppet("Puppet"),
  chef("Chef"),
  sDK("SDK"),
  ansible("Ansible"),
  aRM("ARM"),
  portal("Portal"),
  shell("Shell"),
  other("Other");

  static Toolset fromValue(String value) => switch (value) {
    "Terraform" => .terraform,
    "Puppet" => .puppet,
    "Chef" => .chef,
    "SDK" => .sDK,
    "Ansible" => .ansible,
    "ARM" => .aRM,
    "Portal" => .portal,
    "Shell" => .shell,
    "Other" => .other,
    _ => throw ArgumentError('Unknown Toolset value: $value'),
  };
}
