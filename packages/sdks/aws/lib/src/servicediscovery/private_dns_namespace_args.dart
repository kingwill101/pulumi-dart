// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicediscovery_private_dns_namespace_private_dns_namespace_args_doc}
/// The set of arguments for PrivateDnsNamespace.
/// {@endtemplate}
/// {@macro pulumi_servicediscovery_private_dns_namespace_private_dns_namespace_args_doc}
class const PrivateDnsNamespaceArgs({
  /// The description that you specify for the namespace when you create it.
  final pulumi.Input<String?>? description,

  /// The name of the namespace.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the namespace. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of VPC that you want to associate the namespace with.
  required final pulumi.Input<String> vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'vpc': vpc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpc: pulumi.decodeInput(map['vpc'], pulumi.decodeString),
    );
  }
}
