import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the signature template that contains default UEFI keys.
enum UefiSignatureTemplateName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noSignatureTemplate("NoSignatureTemplate"),
  microsoftUefiCertificateAuthorityTemplate(
    "MicrosoftUefiCertificateAuthorityTemplate",
  ),
  microsoftWindowsTemplate("MicrosoftWindowsTemplate");

  static UefiSignatureTemplateName fromValue(String value) => switch (value) {
    "NoSignatureTemplate" => .noSignatureTemplate,
    "MicrosoftUefiCertificateAuthorityTemplate" =>
      .microsoftUefiCertificateAuthorityTemplate,
    "MicrosoftWindowsTemplate" => .microsoftWindowsTemplate,
    _ => throw ArgumentError('Unknown UefiSignatureTemplateName value: $value'),
  };
}
