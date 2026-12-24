// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsWebAppLogHttpLogAzureBlobStorage({
  /// The retention period in days.
  required final pulumi.Input<int> retentionInDays,

  /// The SAS url to the Azure Blob container.
  required final pulumi.Input<String> sasUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionInDays': retentionInDays,
      'sasUrl': sasUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionInDays: pulumi.decodeInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      sasUrl: pulumi.decodeInput(map['sasUrl'], pulumi.decodeString),
    );
  }
}
