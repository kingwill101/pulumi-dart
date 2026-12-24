import 'package:pulumi/pulumi.dart' as pulumi;

/// Collation of the metadata catalog.
enum CatalogCollationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDATABASEDEFAULT("DATABASE_DEFAULT"),
  valueSQLLatin1GeneralCP1CIAS("SQL_Latin1_General_CP1_CI_AS");

  static CatalogCollationType fromValue(String value) => switch (value) {
    "DATABASE_DEFAULT" => .valueDATABASEDEFAULT,
    "SQL_Latin1_General_CP1_CI_AS" => .valueSQLLatin1GeneralCP1CIAS,
    _ => throw ArgumentError('Unknown CatalogCollationType value: $value'),
  };
}
