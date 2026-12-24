// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage configuration provides the non-secret connection details about the customer storage account that is used to store the environment's data.
class const Gen2StorageConfigurationOutputResponse({
  /// The name of the storage account that will hold the environment's Gen2 data.
  required final pulumi.Input<String> accountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountName': accountName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
    );
  }
}
