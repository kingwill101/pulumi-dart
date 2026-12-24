import 'package:pulumi/pulumi.dart' as pulumi;

enum RegistrationContactNoticesItemDomainsV1alpha2(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  contactNoticeUnspecified("CONTACT_NOTICE_UNSPECIFIED"),
  publicContactDataAcknowledgement("PUBLIC_CONTACT_DATA_ACKNOWLEDGEMENT");

  static RegistrationContactNoticesItemDomainsV1alpha2 fromValue(
    String value,
  ) => switch (value) {
    "CONTACT_NOTICE_UNSPECIFIED" => .contactNoticeUnspecified,
    "PUBLIC_CONTACT_DATA_ACKNOWLEDGEMENT" => .publicContactDataAcknowledgement,
    _ => throw ArgumentError(
      'Unknown RegistrationContactNoticesItemDomainsV1alpha2 value: $value',
    ),
  };
}
