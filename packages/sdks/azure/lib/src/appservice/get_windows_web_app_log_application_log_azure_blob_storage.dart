// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsWebAppLogApplicationLogAzureBlobStorage({
  /// The level at which to log. Possible values include `Error`, `Warning`, `Information`, `Verbose` and `Off`. **NOTE:** this field is not available for `httpLogs`
  required final pulumi.Input<String> level,

  /// The retention period in days.
  required final pulumi.Input<int> retentionInDays,

  /// The SAS url to the Azure Blob container.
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
