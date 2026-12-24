// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_variables_bool.dart';
import 'get_variables_datetime.dart';
import 'get_variables_encrypted.dart';
import 'get_variables_int.dart';
import 'get_variables_null.dart';
import 'get_variables_object.dart';
import 'get_variables_string.dart';

/// Result data returned by getVariables.
class const GetVariablesResult({
  final String? automationAccountId,

  /// One or more `variable` blocks as defined below for each boolean variable.
  final List<GetVariablesBool>? bools,

  /// One or more `variable` blocks as defined below for each datetime variable.
  final List<GetVariablesDatetime>? datetimes,

  /// Specifies if the Automation Variable is encrypted.
  final List<GetVariablesEncrypted>? encrypteds,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// One or more `variable` blocks as defined below for each int variable.
  final List<GetVariablesInt>? ints,

  /// One or more `variable` blocks as defined below for each null variable.
  final List<GetVariablesNull>? nulls,
  final List<GetVariablesObject>? objects,

  /// One or more `variable` blocks as defined below for each string variable.
  final List<GetVariablesString>? strings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountId': ?automationAccountId,
      'bools': ?switch (bools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVariablesBool, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'datetimes': ?switch (datetimes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVariablesDatetime, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'encrypteds': ?switch (encrypteds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVariablesEncrypted, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ints': ?switch (ints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVariablesInt, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'nulls': ?switch (nulls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVariablesNull, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'objects': ?switch (objects) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVariablesObject, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'strings': ?switch (strings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVariablesString, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountId: pulumi.decodeOptional(
        map['automationAccountId'],
        pulumi.decodeString,
      ),
      bools: pulumi.decodeOptional(
        map['bools'],
        (value) => pulumi.decodeObjectList(value, GetVariablesBool.fromMap),
      ),
      datetimes: pulumi.decodeOptional(
        map['datetimes'],
        (value) => pulumi.decodeObjectList(value, GetVariablesDatetime.fromMap),
      ),
      encrypteds: pulumi.decodeOptional(
        map['encrypteds'],
        (value) =>
            pulumi.decodeObjectList(value, GetVariablesEncrypted.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ints: pulumi.decodeOptional(
        map['ints'],
        (value) => pulumi.decodeObjectList(value, GetVariablesInt.fromMap),
      ),
      nulls: pulumi.decodeOptional(
        map['nulls'],
        (value) => pulumi.decodeObjectList(value, GetVariablesNull.fromMap),
      ),
      objects: pulumi.decodeOptional(
        map['objects'],
        (value) => pulumi.decodeObjectList(value, GetVariablesObject.fromMap),
      ),
      strings: pulumi.decodeOptional(
        map['strings'],
        (value) => pulumi.decodeObjectList(value, GetVariablesString.fromMap),
      ),
    );
  }
}
