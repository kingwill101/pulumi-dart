import 'package:pulumi/pulumi.dart' as pulumi;

/// Property protocol
enum HeaderProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dCERPC("DCERPC"),
  dHCP("DHCP"),
  dNS("DNS"),
  fTP("FTP"),
  hTTP("HTTP"),
  iCMP("ICMP"),
  iKEV2("IKEV2"),
  iMAP("IMAP"),
  iP("IP"),
  kRB5("KRB5"),
  mSN("MSN"),
  nTP("NTP"),
  sMB("SMB"),
  sMTP("SMTP"),
  sSH("SSH"),
  tCP("TCP"),
  tFTP("TFTP"),
  tLS("TLS"),
  uDP("UDP");

  static HeaderProtocol fromValue(String value) => switch (value) {
    "DCERPC" => .dCERPC,
    "DHCP" => .dHCP,
    "DNS" => .dNS,
    "FTP" => .fTP,
    "HTTP" => .hTTP,
    "ICMP" => .iCMP,
    "IKEV2" => .iKEV2,
    "IMAP" => .iMAP,
    "IP" => .iP,
    "KRB5" => .kRB5,
    "MSN" => .mSN,
    "NTP" => .nTP,
    "SMB" => .sMB,
    "SMTP" => .sMTP,
    "SSH" => .sSH,
    "TCP" => .tCP,
    "TFTP" => .tFTP,
    "TLS" => .tLS,
    "UDP" => .uDP,
    _ => throw ArgumentError('Unknown HeaderProtocol value: $value'),
  };
}
