import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the mode of VM Guest Patching to IaaS virtual machine or virtual
/// machines associated to virtual machine scale set with OrchestrationMode as
/// Flexible.&lt;br /&gt;&lt;br /&gt; Possible values are:&lt;br /&gt;&lt;br /&gt; **ImageDefault** - The
/// virtual machine's default patching configuration is used. &lt;br /&gt;&lt;br /&gt;
/// **AutomaticByPlatform** - The virtual machine will be automatically updated by
/// the platform. The property provisionVMAgent must be true
enum LinuxVMGuestPatchMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  imageDefault("ImageDefault"),
  automaticByPlatform("AutomaticByPlatform");

  static LinuxVMGuestPatchMode fromValue(String value) => switch (value) {
    "ImageDefault" => .imageDefault,
    "AutomaticByPlatform" => .automaticByPlatform,
    _ => throw ArgumentError('Unknown LinuxVMGuestPatchMode value: $value'),
  };
}
