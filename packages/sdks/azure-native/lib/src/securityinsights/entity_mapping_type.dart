import 'package:pulumi/pulumi.dart' as pulumi;

/// The V3 type of the mapped entity
enum EntityMappingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAccount("Account"),
  valueHost("Host"),
  valueIP("IP"),
  valueMalware("Malware"),
  valueFile("File"),
  valueProcess("Process"),
  valueCloudApplication("CloudApplication"),
  valueDNS("DNS"),
  valueAzureResource("AzureResource"),
  valueFileHash("FileHash"),
  valueRegistryKey("RegistryKey"),
  valueRegistryValue("RegistryValue"),
  valueSecurityGroup("SecurityGroup"),
  valueURL("URL"),
  valueMailbox("Mailbox"),
  valueMailCluster("MailCluster"),
  valueMailMessage("MailMessage"),
  valueSubmissionMail("SubmissionMail");

  static EntityMappingType fromValue(String value) => switch (value) {
    "Account" => .valueAccount,
    "Host" => .valueHost,
    "IP" => .valueIP,
    "Malware" => .valueMalware,
    "File" => .valueFile,
    "Process" => .valueProcess,
    "CloudApplication" => .valueCloudApplication,
    "DNS" => .valueDNS,
    "AzureResource" => .valueAzureResource,
    "FileHash" => .valueFileHash,
    "RegistryKey" => .valueRegistryKey,
    "RegistryValue" => .valueRegistryValue,
    "SecurityGroup" => .valueSecurityGroup,
    "URL" => .valueURL,
    "Mailbox" => .valueMailbox,
    "MailCluster" => .valueMailCluster,
    "MailMessage" => .valueMailMessage,
    "SubmissionMail" => .valueSubmissionMail,
    _ => throw ArgumentError('Unknown EntityMappingType value: $value'),
  };
}
