// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsWebAppSlotLogsApplicationLogsAzureBlobStorage({
  /// The level at which to log. Possible values include `Error`, `Warning`, `Information`, `Verbose` and `Off`. **NOTE:** this field is not available for `httpLogs`
  required final pulumi.Input<String> level,

  /// The time in days after which to remove blobs. A value of `0` means no retention.
  required final pulumi.Input<int> retentionInDays,

  /// SAS url to an Azure blob container with read/write/list/delete permissions.
  ///
  /// &gt; **Note:** There isn't enough information to for the provider to generate the `sasUrl` from `data.azurerm_storage_account_sas` and it should be built by hand (i.e. `https://${azurerm_storage_account.example.name}.blob.core.windows.net/${azurerm_storage_container.example.name}${data.azurerm_storage_account_sas.example.sas}&sr=b`).
  required final pulumi.Input<String> sasUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'level': level,
      'retentionInDays': retentionInDays,
      'sasUrl': sasUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeInput(map['level'], pulumi.decodeString),
      retentionInDays: pulumi.decodeInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      sasUrl: pulumi.decodeInput(map['sasUrl'], pulumi.decodeString),
    );
  }
}
