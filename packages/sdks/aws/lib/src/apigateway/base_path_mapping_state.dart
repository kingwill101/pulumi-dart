// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BasePathMapping resources.
class const BasePathMappingState({
  /// Path segment that must be prepended to the path when accessing the API via this mapping. If omitted, the API is exposed at the root of the given domain.
  final pulumi.Input<String?>? basePath,

  /// Already-registered domain name to connect the API to.
  final pulumi.Input<String?>? domainName,

  /// Identifier for the domain name resource. Supported only for private custom domain names.
  final pulumi.Input<String?>? domainNameId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the API to connect.
  final pulumi.Input<dynamic>? restApi,

  /// Name of a specific deployment stage to expose at the given path. If omitted, callers may select any stage by including its name as a path element after the base path.
  final pulumi.Input<String?>? stageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePath': ?basePath,
      'domainName': ?domainName,
      'domainNameId': ?domainNameId,
      'region': ?region,
      'restApi': ?restApi,
      'stageName': ?stageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basePath: pulumi.decodeOptionalInput(
        map['basePath'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainNameId: pulumi.decodeOptionalInput(
        map['domainNameId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApi: pulumi.decodeOptionalInput(map['restApi'], (value) => value),
      stageName: pulumi.decodeOptionalInput(
        map['stageName'],
        pulumi.decodeString,
      ),
    );
  }
}
