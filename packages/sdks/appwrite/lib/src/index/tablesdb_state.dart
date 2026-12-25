import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Tablesdb resources.
class const TablesdbState({
  /// The database creation timestamp.
  final pulumi.Input<String?>? createdAt,

  /// Whether the database is enabled. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The database name.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The database ID. Must be unique within the project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tablesdbId,

  /// The database last update timestamp.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'name': ?name,
      'projectId': ?projectId,
      'tablesdbId': ?tablesdbId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      tablesdbId: pulumi.decodeOptionalInput(
        map['tablesdbId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
