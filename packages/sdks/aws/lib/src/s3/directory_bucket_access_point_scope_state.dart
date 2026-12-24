// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'directory_bucket_access_point_scope_scope.dart';

/// Input properties used for looking up and filtering DirectoryBucketAccessPointScope resources.
class const DirectoryBucketAccessPointScopeState({
  /// AWS account ID that owns the specified access point.
  final pulumi.Input<String?>? accountId,

  /// Name of the access point that you want to apply the scope to.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// . Scope is used to restrict access to specific prefixes, API operations, or a combination of both. To remove the `scope`, set it to `{permissions=[] prefixes=[]}`. The default scope is `{permissions=[] prefixes=[]}`.
  final pulumi.Input<DirectoryBucketAccessPointScopeScope?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'name': ?name,
      'region': ?region,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryBucketAccessPointScopeScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        DirectoryBucketAccessPointScopeScope.fromMap,
      ),
    );
  }
}
