// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_imagebuilder_component_component_args_doc}
/// The set of arguments for Component.
/// {@endtemplate}
/// {@macro pulumi_imagebuilder_component_component_args_doc}
class const ComponentArgs({
  /// Change description of the component.
  final pulumi.Input<String?>? changeDescription,

  /// Inline YAML string with data of the component. Exactly one of `data` and `uri` can be specified. the provider will only perform drift detection of its value when present in a configuration.
  final pulumi.Input<String?>? data,

  /// Description of the component.
  final pulumi.Input<String?>? description,

  /// ARN of the KMS Key used to encrypt the component.
  final pulumi.Input<String?>? kmsKeyId,

  /// Name of the component.
  final pulumi.Input<String?>? name,

  /// Platform of the component.
  required final pulumi.Input<String> platform,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to retain the old version when the resource is destroyed or replacement is necessary. Defaults to `false`.
  final pulumi.Input<bool?>? skipDestroy,

  /// Set of Operating Systems (OS) supported by the component.
  final pulumi.Input<List<String>?>? supportedOsVersions,

  /// Key-value map of resource tags for the component. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// S3 URI with data of the component. Exactly one of `data` and `uri` can be specified.
  ///
  /// &gt; **NOTE:** Updating `data` or `uri` requires specifying a new `version`. This causes replacement of the resource. The `skipDestroy` argument can be used to retain the old version.
  final pulumi.Input<String?>? uri,

  /// Version of the component.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeDescription': ?changeDescription,
      'data': ?data,
      'description': ?description,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'platform': platform,
      'region': ?region,
      'skipDestroy': ?skipDestroy,
      'supportedOsVersions': ?supportedOsVersions,
      'tags': ?tags,
      'uri': ?uri,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeDescription: pulumi.decodeOptionalInput(
        map['changeDescription'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      platform: pulumi.decodeInput(map['platform'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      supportedOsVersions: pulumi.decodeOptionalInput(
        map['supportedOsVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
