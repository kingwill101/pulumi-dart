// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model for API authentication for working with service bus or storage account.
class const GenericBlobSbsAuthModelResponse({
  /// Credentials for service bus namespace, keyvault uri for access key
  final pulumi.Input<Map<String, String>?>? credentialsConfig,

  /// Credentials for storage account, keyvault uri for access key
  final pulumi.Input<Map<String, String>?>? storageAccountCredentialsConfig,

  /// Type of paging
  /// Expected value is 'ServiceBus'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialsConfig': ?credentialsConfig,
      'storageAccountCredentialsConfig': ?storageAccountCredentialsConfig,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsConfig: pulumi.decodeOptionalInput(
        map['credentialsConfig'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      storageAccountCredentialsConfig: pulumi.decodeOptionalInput(
        map['storageAccountCredentialsConfig'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
