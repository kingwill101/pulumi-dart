import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the mode of VM Guest Patch Assessment for the IaaS virtual
/// machine.&lt;br /&gt;&lt;br /&gt; Possible values are:&lt;br /&gt;&lt;br /&gt; **ImageDefault** - You
/// control the timing of patch assessments on a virtual machine. &lt;br /&gt;&lt;br /&gt;
/// **AutomaticByPlatform** - The platform will trigger periodic patch assessments.
/// The property provisionVMAgent must be true.
enum LinuxPatchAssessmentMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  imageDefault("ImageDefault"),
  automaticByPlatform("AutomaticByPlatform");

  static LinuxPatchAssessmentMode fromValue(String value) => switch (value) {
    "ImageDefault" => .imageDefault,
    "AutomaticByPlatform" => .automaticByPlatform,
    _ => throw ArgumentError('Unknown LinuxPatchAssessmentMode value: $value'),
  };
}
