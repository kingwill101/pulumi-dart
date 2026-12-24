// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanDataDocumentationSpec({
  /// If set, the latest DataScan job result will be published to Knowledge Catalog.
  final pulumi.Input<bool?>? catalogPublishingEnabled,

  /// Specifies which components of the data documentation to generate. Any component that is required to generate the specified components will also be generated. If no generation scope is specified, all available documentation components will be generated.
  /// Each value may be one of: `ALL`, `TABLE_AND_COLUMN_DESCRIPTIONS`, `SQL_QUERIES`, `BUSINESS_GLOSSARY_TERM_ASSOCIATIONS`.
  final pulumi.Input<List<String>?>? generationScopes,

  /// The SQL dialect to use in the generated SQL queries.
  /// If not specified, the default dialect is Google SQL.
  /// Possible values are: `GOOGLE_SQL`, `SPARK_SQL`.
  final pulumi.Input<String?>? sqlDialect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogPublishingEnabled': ?catalogPublishingEnabled,
      'generationScopes': ?generationScopes,
      'sqlDialect': ?sqlDialect,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogPublishingEnabled: pulumi.decodeOptionalInput(
        map['catalogPublishingEnabled'],
        pulumi.decodeBool,
      ),
      generationScopes: pulumi.decodeOptionalInput(
        map['generationScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sqlDialect: pulumi.decodeOptionalInput(
        map['sqlDialect'],
        pulumi.decodeString,
      ),
    );
  }
}
