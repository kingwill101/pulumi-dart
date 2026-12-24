// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_provider_settings.dart';

/// {@template pulumi_dms_data_provider_data_provider_args_doc}
/// The set of arguments for DataProvider.
/// {@endtemplate}
/// {@macro pulumi_dms_data_provider_data_provider_args_doc}
class const DataProviderArgs({
  /// Description of the data provider.
  final pulumi.Input<String?>? description,

  /// Database engine for the data provider. Valid values: `aurora`, `aurora-postgresql`, `db2`, `db2-zos`, `docdb`, `mariadb`, `mongodb`, `mysql`, `oracle`, `postgres`, `redshift`, `sqlserver`, and `sybase`. Use `aurora` for Amazon Aurora MySQL-Compatible Edition.
  required final pulumi.Input<String> engine,

  /// Name of the data provider. AWS generates a name when omitted.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Database connection settings. Configure exactly one block matching `engine`. See `settings` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<DataProviderSettings> settings,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whether to create a virtual data provider, which does not require a connection to a database. Defaults to `false`.
  final pulumi.Input<bool?>? virtual,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'engine': engine,
      'name': ?name,
      'region': ?region,
      'settings':
          pulumi.Input.mapInputValue<
            DataProviderSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'tags': ?tags,
      'virtual': ?virtual,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      settings: pulumi.decodeObjectInput(
        map['settings'],
        DataProviderSettings.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtual: pulumi.decodeOptionalInput(map['virtual'], pulumi.decodeBool),
    );
  }
}
