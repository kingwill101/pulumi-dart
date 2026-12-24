// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties related to Azure Data Explorer (Adx) Resource
class const AdxProfileResponse({
  /// Data Ingestion Uri of Adx Resource
  required final pulumi.Input<String> dataIngestionUri,

  /// Resource Id of Adx Resource
  required final pulumi.Input<String> id,

  /// Uri of Adx Resource
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataIngestionUri': dataIngestionUri,
      'id': id,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataIngestionUri: pulumi.decodeInput(
        map['dataIngestionUri'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
