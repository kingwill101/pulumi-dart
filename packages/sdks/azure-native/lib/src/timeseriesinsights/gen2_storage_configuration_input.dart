// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage configuration provides the connection details that allows the Time Series Insights service to connect to the customer storage account that is used to store the environment's data.
class const Gen2StorageConfigurationInput({
  /// The name of the storage account that will hold the environment's Gen2 data.
  required final pulumi.Input<String> accountName,

  /// The value of the management key that grants the Time Series Insights service write access to the storage account. This property is not shown in environment responses.
  required final pulumi.Input<String> managementKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'managementKey': managementKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      managementKey: pulumi.decodeInput(
        map['managementKey'],
        pulumi.decodeString,
      ),
    );
  }
}
