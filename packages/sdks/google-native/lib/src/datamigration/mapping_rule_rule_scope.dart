import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The rule scope
enum MappingRuleRuleScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseEntityTypeUnspecified("DATABASE_ENTITY_TYPE_UNSPECIFIED"),
  databaseEntityTypeSchema("DATABASE_ENTITY_TYPE_SCHEMA"),
  databaseEntityTypeTable("DATABASE_ENTITY_TYPE_TABLE"),
  databaseEntityTypeColumn("DATABASE_ENTITY_TYPE_COLUMN"),
  databaseEntityTypeConstraint("DATABASE_ENTITY_TYPE_CONSTRAINT"),
  databaseEntityTypeIndex("DATABASE_ENTITY_TYPE_INDEX"),
  databaseEntityTypeTrigger("DATABASE_ENTITY_TYPE_TRIGGER"),
  databaseEntityTypeView("DATABASE_ENTITY_TYPE_VIEW"),
  databaseEntityTypeSequence("DATABASE_ENTITY_TYPE_SEQUENCE"),
  databaseEntityTypeStoredProcedure("DATABASE_ENTITY_TYPE_STORED_PROCEDURE"),
  databaseEntityTypeFunction("DATABASE_ENTITY_TYPE_FUNCTION"),
  databaseEntityTypeSynonym("DATABASE_ENTITY_TYPE_SYNONYM"),
  databaseEntityTypeDatabasePackage("DATABASE_ENTITY_TYPE_DATABASE_PACKAGE"),
  databaseEntityTypeUdt("DATABASE_ENTITY_TYPE_UDT"),
  databaseEntityTypeMaterializedView("DATABASE_ENTITY_TYPE_MATERIALIZED_VIEW"),
  databaseEntityTypeDatabase("DATABASE_ENTITY_TYPE_DATABASE");

  static MappingRuleRuleScope fromValue(String value) => switch (value) {
    "DATABASE_ENTITY_TYPE_UNSPECIFIED" => .databaseEntityTypeUnspecified,
    "DATABASE_ENTITY_TYPE_SCHEMA" => .databaseEntityTypeSchema,
    "DATABASE_ENTITY_TYPE_TABLE" => .databaseEntityTypeTable,
    "DATABASE_ENTITY_TYPE_COLUMN" => .databaseEntityTypeColumn,
    "DATABASE_ENTITY_TYPE_CONSTRAINT" => .databaseEntityTypeConstraint,
    "DATABASE_ENTITY_TYPE_INDEX" => .databaseEntityTypeIndex,
    "DATABASE_ENTITY_TYPE_TRIGGER" => .databaseEntityTypeTrigger,
    "DATABASE_ENTITY_TYPE_VIEW" => .databaseEntityTypeView,
    "DATABASE_ENTITY_TYPE_SEQUENCE" => .databaseEntityTypeSequence,
    "DATABASE_ENTITY_TYPE_STORED_PROCEDURE" =>
      .databaseEntityTypeStoredProcedure,
    "DATABASE_ENTITY_TYPE_FUNCTION" => .databaseEntityTypeFunction,
    "DATABASE_ENTITY_TYPE_SYNONYM" => .databaseEntityTypeSynonym,
    "DATABASE_ENTITY_TYPE_DATABASE_PACKAGE" =>
      .databaseEntityTypeDatabasePackage,
    "DATABASE_ENTITY_TYPE_UDT" => .databaseEntityTypeUdt,
    "DATABASE_ENTITY_TYPE_MATERIALIZED_VIEW" =>
      .databaseEntityTypeMaterializedView,
    "DATABASE_ENTITY_TYPE_DATABASE" => .databaseEntityTypeDatabase,
    _ => throw ArgumentError('Unknown MappingRuleRuleScope value: $value'),
  };
}
