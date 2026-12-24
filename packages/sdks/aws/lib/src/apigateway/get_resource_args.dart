// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_get_resource_get_resource_args_doc}
/// Arguments for getResource.
/// {@endtemplate}
/// {@macro pulumi_apigateway_get_resource_get_resource_args_doc}
class const GetResourceArgs({
  /// Full path of the resource.  If no path is found, an error will be returned.
  required final pulumi.Input<String> path,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// REST API ID that owns the resource. If no REST API is found, an error will be returned.
  required final pulumi.Input<String> restApiId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': path,
      'region': ?region,
      'restApiId': restApiId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApiId: pulumi.decodeInput(map['restApiId'], pulumi.decodeString),
    );
  }
}
