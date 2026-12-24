// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Resource resources.
class const ResourceState({
  /// ID of the parent API resource
  final pulumi.Input<String?>? parentId,

  /// Complete path for this API resource, including all parent paths.
  final pulumi.Input<String?>? path,

  /// Last path segment of this API resource.
  final pulumi.Input<String?>? pathPart,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the associated REST API
  final pulumi.Input<dynamic>? restApi,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentId': ?parentId,
      'path': ?path,
      'pathPart': ?pathPart,
      'region': ?region,
      'restApi': ?restApi,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentId: pulumi.decodeOptionalInput(
        map['parentId'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      pathPart: pulumi.decodeOptionalInput(
        map['pathPart'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApi: pulumi.decodeOptionalInput(map['restApi'], (value) => value),
    );
  }
}
