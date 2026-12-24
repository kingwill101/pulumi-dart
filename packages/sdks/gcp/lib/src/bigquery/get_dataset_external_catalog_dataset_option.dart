// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatasetExternalCatalogDatasetOption({
  /// The storage location URI for all tables in the dataset. Equivalent to hive metastore's
  /// database locationUri. Maximum length of 1024 characters.
  required final pulumi.Input<String> defaultStorageLocationUri,

  /// A map of key value pairs defining the parameters and properties of the open source schema.
  /// Maximum size of 2Mib.
  required final pulumi.Input<Map<String, String>> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultStorageLocationUri': defaultStorageLocationUri,
      'parameters': parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultStorageLocationUri: pulumi.decodeInput(
        map['defaultStorageLocationUri'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
