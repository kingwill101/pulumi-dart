import 'package:pulumi/pulumi.dart' as pulumi;

/// The offer type for the database
enum DatabaseAccountOfferType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard");

  static DatabaseAccountOfferType fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown DatabaseAccountOfferType value: $value'),
  };
}
