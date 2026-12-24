// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamOpensearchConfigurationDocumentIdOptions({
  /// Method for setting up document ID. Valid values: `FIREHOSE_DEFAULT`, `NO_DOCUMENT_ID`.
  required final pulumi.Input<String> defaultDocumentIdFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultDocumentIdFormat': defaultDocumentIdFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultDocumentIdFormat: pulumi.decodeInput(
        map['defaultDocumentIdFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
