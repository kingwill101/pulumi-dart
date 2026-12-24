// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_defined_function_resource_uri.dart';

/// {@template pulumi_glue_user_defined_function_user_defined_function_args_doc}
/// The set of arguments for UserDefinedFunction.
/// {@endtemplate}
/// {@macro pulumi_glue_user_defined_function_user_defined_function_args_doc}
class const UserDefinedFunctionArgs({
  /// ID of the Glue Catalog to create the function in. If omitted, this defaults to the AWS Account ID.
  final pulumi.Input<String?>? catalogId,

  /// Java class that contains the function code.
  required final pulumi.Input<String> className,

  /// Name of the Database to create the Function.
  required final pulumi.Input<String> databaseName,

  /// Name of the function.
  final pulumi.Input<String?>? name,

  /// Owner of the function.
  required final pulumi.Input<String> ownerName,

  /// Owner type. can be one of `USER`, `ROLE`, and `GROUP`.
  required final pulumi.Input<String> ownerType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for Resource URIs. See `resourceUris` Block below for more details.
  final pulumi.Input<List<UserDefinedFunctionResourceUri>?>? resourceUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'className': className,
      'databaseName': databaseName,
      'name': ?name,
      'ownerName': ownerName,
      'ownerType': ownerType,
      'region': ?region,
      'resourceUris':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserDefinedFunctionResourceUri>,
            List<Map<String, dynamic>>
          >(
            resourceUris,
            (value) =>
                pulumi.Input.encodeList<
                  UserDefinedFunctionResourceUri,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      className: pulumi.decodeInput(map['className'], pulumi.decodeString),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerName: pulumi.decodeInput(map['ownerName'], pulumi.decodeString),
      ownerType: pulumi.decodeInput(map['ownerType'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceUris: pulumi.decodeOptionalInput(
        map['resourceUris'],
        (value) => pulumi.decodeObjectList(
          value,
          UserDefinedFunctionResourceUri.fromMap,
        ),
      ),
    );
  }
}
