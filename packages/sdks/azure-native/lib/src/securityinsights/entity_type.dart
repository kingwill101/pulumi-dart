import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the query's source entity
enum EntityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAccount("Account"),
  valueHost("Host"),
  valueFile("File"),
  valueAzureResource("AzureResource"),
  valueCloudApplication("CloudApplication"),
  valueDNS("DNS"),
  valueFileHash("FileHash"),
  valueIP("IP"),
  valueMalware("Malware"),
  valueProcess("Process"),
  valueRegistryKey("RegistryKey"),
  valueRegistryValue("RegistryValue"),
  valueSecurityGroup("SecurityGroup"),
  valueURL("URL"),
  valueIoTDevice("IoTDevice"),
  valueSecurityAlert("SecurityAlert"),
  valueHuntingBookmark("HuntingBookmark"),
  valueMailCluster("MailCluster"),
  valueMailMessage("MailMessage"),
  valueMailbox("Mailbox"),
  valueSubmissionMail("SubmissionMail"),
  valueNic("Nic");

  static EntityType fromValue(String value) => switch (value) {
    "Account" => .valueAccount,
    "Host" => .valueHost,
    "File" => .valueFile,
    "AzureResource" => .valueAzureResource,
    "CloudApplication" => .valueCloudApplication,
    "DNS" => .valueDNS,
    "FileHash" => .valueFileHash,
    "IP" => .valueIP,
    "Malware" => .valueMalware,
    "Process" => .valueProcess,
    "RegistryKey" => .valueRegistryKey,
    "RegistryValue" => .valueRegistryValue,
    "SecurityGroup" => .valueSecurityGroup,
    "URL" => .valueURL,
    "IoTDevice" => .valueIoTDevice,
    "SecurityAlert" => .valueSecurityAlert,
    "HuntingBookmark" => .valueHuntingBookmark,
    "MailCluster" => .valueMailCluster,
    "MailMessage" => .valueMailMessage,
    "Mailbox" => .valueMailbox,
    "SubmissionMail" => .valueSubmissionMail,
    "Nic" => .valueNic,
    _ => throw ArgumentError('Unknown EntityType value: $value'),
  };
}
