import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of storage accessed on the storage account.
enum AccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeneralPurposeStorage("GeneralPurposeStorage"),
  valueBlobStorage("BlobStorage");

  static AccountType fromValue(String value) => switch (value) {
    "GeneralPurposeStorage" => .valueGeneralPurposeStorage,
    "BlobStorage" => .valueBlobStorage,
    _ => throw ArgumentError('Unknown AccountType value: $value'),
  };
}
