// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_supported_database_flags_supported_database_flag_integer_restrictions.dart';
import 'get_supported_database_flags_supported_database_flag_string_restrictions.dart';

class const GetSupportedDatabaseFlagsSupportedDatabaseFlag({
  /// Whether the database flag accepts multiple values. If true, a comma-separated list of stringified values may be specified.
  required final pulumi.Input<bool> acceptsMultipleValues,

  /// The name of the database flag, e.g. "maxAllowedPackets". The is a possibly key for the Instance.database_flags map field.
  required final pulumi.Input<String> flagName,

  /// Restriction on `INTEGER` type value. Specifies the minimum value and the maximum value that can be specified, if applicable.
  required final pulumi.Input<
    GetSupportedDatabaseFlagsSupportedDatabaseFlagIntegerRestrictions
  >
  integerRestrictions,

  /// The name of the flag resource, following Google Cloud conventions, e.g.: * projects/{project}/locations/{location}/flags/{flag} This field currently has no semantic meaning.
  required final pulumi.Input<String> name,

  /// Whether setting or updating this flag on an Instance requires a database restart. If a flag that requires database restart is set, the backend will automatically restart the database (making sure to satisfy any availability SLO's).
  required final pulumi.Input<bool> requiresDbRestart,

  /// Restriction on `STRING` type value. The list of allowed values, if bounded. This field will be empty if there is a unbounded number of allowed values.
  required final pulumi.Input<
    GetSupportedDatabaseFlagsSupportedDatabaseFlagStringRestrictions
  >
  stringRestrictions,

  /// Major database engine versions for which this flag is supported. The supported values are `POSTGRES_14` and `DATABASE_VERSION_UNSPECIFIED`.
  required final pulumi.Input<List<String>> supportedDbVersions,

  /// ValueType describes the semantic type of the value that the flag accepts. Regardless of the ValueType, the Instance.database_flags field accepts the stringified version of the value, i.e. "20" or "3.14". The supported values are `VALUE_TYPE_UNSPECIFIED`, `STRING`, `INTEGER`, `FLOAT` and `NONE`.
  required final pulumi.Input<String> valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptsMultipleValues': acceptsMultipleValues,
      'flagName': flagName,
      'integerRestrictions':
          pulumi.Input.mapInputValue<
            GetSupportedDatabaseFlagsSupportedDatabaseFlagIntegerRestrictions,
            Map<String, dynamic>
          >(integerRestrictions, (value) => value.toMap()),
      'name': name,
      'requiresDbRestart': requiresDbRestart,
      'stringRestrictions':
          pulumi.Input.mapInputValue<
            GetSupportedDatabaseFlagsSupportedDatabaseFlagStringRestrictions,
            Map<String, dynamic>
          >(stringRestrictions, (value) => value.toMap()),
      'supportedDbVersions': supportedDbVersions,
      'valueType': valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptsMultipleValues: pulumi.decodeInput(
        map['acceptsMultipleValues'],
        pulumi.decodeBool,
      ),
      flagName: pulumi.decodeInput(map['flagName'], pulumi.decodeString),
      integerRestrictions: pulumi.decodeObjectInput(
        map['integerRestrictions'],
        GetSupportedDatabaseFlagsSupportedDatabaseFlagIntegerRestrictions
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requiresDbRestart: pulumi.decodeInput(
        map['requiresDbRestart'],
        pulumi.decodeBool,
      ),
      stringRestrictions: pulumi.decodeObjectInput(
        map['stringRestrictions'],
        GetSupportedDatabaseFlagsSupportedDatabaseFlagStringRestrictions
            .fromMap,
      ),
      supportedDbVersions: pulumi.decodeInput(
        map['supportedDbVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      valueType: pulumi.decodeInput(map['valueType'], pulumi.decodeString),
    );
  }
}
