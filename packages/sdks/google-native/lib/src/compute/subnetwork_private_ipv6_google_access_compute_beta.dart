import 'package:pulumi/pulumi.dart' as pulumi;

/// This field is for internal use. This field can be both set at resource creation time and updated using patch.
enum SubnetworkPrivateIpv6GoogleAccessComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  disableGoogleAccess("DISABLE_GOOGLE_ACCESS"),
  enableBidirectionalAccessToGoogle("ENABLE_BIDIRECTIONAL_ACCESS_TO_GOOGLE"),
  enableOutboundVmAccessToGoogle("ENABLE_OUTBOUND_VM_ACCESS_TO_GOOGLE");

  static SubnetworkPrivateIpv6GoogleAccessComputeBeta fromValue(String value) =>
      switch (value) {
        "DISABLE_GOOGLE_ACCESS" => .disableGoogleAccess,
        "ENABLE_BIDIRECTIONAL_ACCESS_TO_GOOGLE" =>
          .enableBidirectionalAccessToGoogle,
        "ENABLE_OUTBOUND_VM_ACCESS_TO_GOOGLE" =>
          .enableOutboundVmAccessToGoogle,
        _ => throw ArgumentError(
          'Unknown SubnetworkPrivateIpv6GoogleAccessComputeBeta value: $value',
        ),
      };
}
