// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_server_scope.dart';

/// {@template pulumi_cognito_resource_server_resource_server_args_doc}
/// The set of arguments for ResourceServer.
/// {@endtemplate}
/// {@macro pulumi_cognito_resource_server_resource_server_args_doc}
class const ResourceServerArgs({
  /// An identifier for the resource server.
  required final pulumi.Input<String> identifier,

  /// A name for the resource server.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A list of Authorization Scope.
  final pulumi.Input<List<ResourceServerScope>?>? scopes,

  /// User pool the client belongs to.
  required final pulumi.Input<String> userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifier': identifier,
      'name': ?name,
      'region': ?region,
      'scopes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceServerScope>,
            List<Map<String, dynamic>>
          >(
            scopes,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceServerScope,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userPoolId': userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeObjectList(value, ResourceServerScope.fromMap),
      ),
      userPoolId: pulumi.decodeInput(map['userPoolId'], pulumi.decodeString),
    );
  }
}
