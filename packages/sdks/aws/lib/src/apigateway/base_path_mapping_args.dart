// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_base_path_mapping_base_path_mapping_args_doc}
/// The set of arguments for BasePathMapping.
/// {@endtemplate}
/// {@macro pulumi_apigateway_base_path_mapping_base_path_mapping_args_doc}
class const BasePathMappingArgs({
  /// Path segment that must be prepended to the path when accessing the API via this mapping. If omitted, the API is exposed at the root of the given domain.
  final pulumi.Input<String?>? basePath,

  /// Already-registered domain name to connect the API to.
  required final pulumi.Input<String> domainName,

  /// Identifier for the domain name resource. Supported only for private custom domain names.
  final pulumi.Input<String?>? domainNameId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the API to connect.
  required final pulumi.Input<dynamic> restApi,

  /// Name of a specific deployment stage to expose at the given path. If omitted, callers may select any stage by including its name as a path element after the base path.
  final pulumi.Input<String?>? stageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePath': ?basePath,
      'domainName': domainName,
      'domainNameId': ?domainNameId,
      'region': ?region,
      'restApi': restApi,
      'stageName': ?stageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basePath: pulumi.decodeOptionalInput(
        map['basePath'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainNameId: pulumi.decodeOptionalInput(
        map['domainNameId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApi: pulumi.decodeInput(map['restApi'], (value) => value),
      stageName: pulumi.decodeOptionalInput(
        map['stageName'],
        pulumi.decodeString,
      ),
    );
  }
}
