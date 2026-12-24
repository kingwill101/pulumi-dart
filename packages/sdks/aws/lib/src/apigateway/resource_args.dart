// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_resource_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_apigateway_resource_resource_args_doc}
class const ResourceArgs({
  /// ID of the parent API resource
  required final pulumi.Input<String> parentId,

  /// Last path segment of this API resource.
  required final pulumi.Input<String> pathPart,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the associated REST API
  required final pulumi.Input<dynamic> restApi,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentId': parentId,
      'pathPart': pathPart,
      'region': ?region,
      'restApi': restApi,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentId: pulumi.decodeInput(map['parentId'], pulumi.decodeString),
      pathPart: pulumi.decodeInput(map['pathPart'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApi: pulumi.decodeInput(map['restApi'], (value) => value),
    );
  }
}
