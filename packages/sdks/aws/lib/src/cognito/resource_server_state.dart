// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_server_scope.dart';

/// Input properties used for looking up and filtering ResourceServer resources.
class const ResourceServerState({
  /// An identifier for the resource server.
  final pulumi.Input<String?>? identifier,

  /// A name for the resource server.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A list of all scopes configured for this resource server in the format identifier/scope_name.
  final pulumi.Input<List<String>?>? scopeIdentifiers,

  /// A list of Authorization Scope.
  final pulumi.Input<List<ResourceServerScope>?>? scopes,

  /// User pool the client belongs to.
  final pulumi.Input<String?>? userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifier': ?identifier,
      'name': ?name,
      'region': ?region,
      'scopeIdentifiers': ?scopeIdentifiers,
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
      'userPoolId': ?userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scopeIdentifiers: pulumi.decodeOptionalInput(
        map['scopeIdentifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeObjectList(value, ResourceServerScope.fromMap),
      ),
      userPoolId: pulumi.decodeOptionalInput(
        map['userPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
