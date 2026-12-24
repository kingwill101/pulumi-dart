// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference.dart';

/// {@template pulumi_webpubsub_web_pub_sub_custom_domain_args_doc}
/// The set of arguments for WebPubSubCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_webpubsub_web_pub_sub_custom_domain_args_doc}
class const WebPubSubCustomDomainArgs({
  /// Reference to a resource.
  required final pulumi.Input<ResourceReference> customCertificate,

  /// The custom domain name.
  required final pulumi.Input<String> domainName,

  /// Custom domain name.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customCertificate':
          pulumi.Input.mapInputValue<ResourceReference, Map<String, dynamic>>(
            customCertificate,
            (value) => value.toMap(),
          ),
      'domainName': domainName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customCertificate: pulumi.decodeObjectInput(
        map['customCertificate'],
        ResourceReference.fromMap,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
