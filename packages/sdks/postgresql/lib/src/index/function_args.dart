// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_arg.dart';

/// {@template pulumi_index_function_function_args_doc}
/// The set of arguments for Function.
/// {@endtemplate}
/// {@macro pulumi_index_function_function_args_doc}
class const FunctionArgs({
  /// List of arguments for the function.
  final pulumi.Input<List<FunctionArg>?>? args,

  /// Function body.
  /// This should be the body content within the `AS $$` and the final `$$`. It will also accept the `AS $$` and `$$` if added.
  required final pulumi.Input<String> body,

  /// The database where the function is located.
  /// If not specified, the function is created in the current database.
  final pulumi.Input<String?>? database,

  /// True to automatically drop objects that depend on the function (such as
  /// operators or triggers), and in turn all objects that depend on those objects. Default is false.
  final pulumi.Input<bool?>? dropCascade,

  /// The function programming language. Can be one of internal, sql, c, plpgsql. Default is plpgsql.
  final pulumi.Input<String?>? language,

  /// The name of the function.
  final pulumi.Input<String?>? name,

  /// Indicates if the function is parallel safe. Can be one of UNSAFE, RESTRICTED, or SAFE. Default is UNSAFE.
  final pulumi.Input<String?>? parallel,

  /// Type that the function returns. It can be computed from the OUT arguments. Default is void.
  final pulumi.Input<String?>? returns,

  /// The schema where the function is located.
  /// If not specified, the function is created in the current schema.
  final pulumi.Input<String?>? schema,

  /// If the function should execute with the permissions of the owner, rather than the permissions of the caller. Default is false.
  final pulumi.Input<bool?>? securityDefiner,

  /// If the function should always return NULL when any of the inputs is NULL. Default is false.
  final pulumi.Input<bool?>? strict,

  /// Defines the volatility of the function. Can be one of VOLATILE, STABLE, or IMMUTABLE. Default is VOLATILE.
  final pulumi.Input<String?>? volatility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionArg>,
            List<Map<String, dynamic>>
          >(
            args,
            (value) =>
                pulumi.Input.encodeList<FunctionArg, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'body': body,
      'database': ?database,
      'dropCascade': ?dropCascade,
      'language': ?language,
      'name': ?name,
      'parallel': ?parallel,
      'returns': ?returns,
      'schema': ?schema,
      'securityDefiner': ?securityDefiner,
      'strict': ?strict,
      'volatility': ?volatility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeObjectList(value, FunctionArg.fromMap),
      ),
      body: pulumi.decodeInput(map['body'], pulumi.decodeString),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      dropCascade: pulumi.decodeOptionalInput(
        map['dropCascade'],
        pulumi.decodeBool,
      ),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parallel: pulumi.decodeOptionalInput(
        map['parallel'],
        pulumi.decodeString,
      ),
      returns: pulumi.decodeOptionalInput(map['returns'], pulumi.decodeString),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      securityDefiner: pulumi.decodeOptionalInput(
        map['securityDefiner'],
        pulumi.decodeBool,
      ),
      strict: pulumi.decodeOptionalInput(map['strict'], pulumi.decodeBool),
      volatility: pulumi.decodeOptionalInput(
        map['volatility'],
        pulumi.decodeString,
      ),
    );
  }
}
