import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the align mode between Virtual Machine Scale Set compute and storage Fault Domain count.
enum ZonalPlatformFaultDomainAlignMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aligned("Aligned"),
  unaligned("Unaligned");

  static ZonalPlatformFaultDomainAlignMode fromValue(String value) =>
      switch (value) {
        "Aligned" => .aligned,
        "Unaligned" => .unaligned,
        _ => throw ArgumentError(
          'Unknown ZonalPlatformFaultDomainAlignMode value: $value',
        ),
      };
}
