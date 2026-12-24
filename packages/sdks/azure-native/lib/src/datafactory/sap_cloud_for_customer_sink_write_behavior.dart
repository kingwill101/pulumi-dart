import 'package:pulumi/pulumi.dart' as pulumi;

/// The write behavior for the operation. Default is 'Insert'.
enum SapCloudForCustomerSinkWriteBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  insert("Insert"),
  update("Update");

  static SapCloudForCustomerSinkWriteBehavior fromValue(String value) =>
      switch (value) {
        "Insert" => .insert,
        "Update" => .update,
        _ => throw ArgumentError(
          'Unknown SapCloudForCustomerSinkWriteBehavior value: $value',
        ),
      };
}
