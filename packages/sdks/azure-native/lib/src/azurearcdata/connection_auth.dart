import 'package:pulumi/pulumi.dart' as pulumi;

/// Permitted authentication modes for the mirroring endpoint.
enum ConnectionAuth(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindowsNTLM("Windows_NTLM"),
  valueWindowsKerberos("Windows_Kerberos"),
  valueWindowsNegotiate("Windows_Negotiate"),
  valueCertificate("Certificate"),
  valueWindowsNTLMCertificate("Windows_NTLM_Certificate"),
  valueWindowsKerberosCertificate("Windows_Kerberos_Certificate"),
  valueWindowsNegotiateCertificate("Windows_Negotiate_Certificate"),
  valueCertificateWindowsNTLM("Certificate_Windows_NTLM"),
  valueCertificateWindowsKerberos("Certificate_Windows_Kerberos"),
  valueCertificateWindowsNegotiate("Certificate_Windows_Negotiate");

  static ConnectionAuth fromValue(String value) => switch (value) {
    "Windows_NTLM" => .valueWindowsNTLM,
    "Windows_Kerberos" => .valueWindowsKerberos,
    "Windows_Negotiate" => .valueWindowsNegotiate,
    "Certificate" => .valueCertificate,
    "Windows_NTLM_Certificate" => .valueWindowsNTLMCertificate,
    "Windows_Kerberos_Certificate" => .valueWindowsKerberosCertificate,
    "Windows_Negotiate_Certificate" => .valueWindowsNegotiateCertificate,
    "Certificate_Windows_NTLM" => .valueCertificateWindowsNTLM,
    "Certificate_Windows_Kerberos" => .valueCertificateWindowsKerberos,
    "Certificate_Windows_Negotiate" => .valueCertificateWindowsNegotiate,
    _ => throw ArgumentError('Unknown ConnectionAuth value: $value'),
  };
}
