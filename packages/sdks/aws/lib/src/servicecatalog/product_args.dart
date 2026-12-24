// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'product_provisioning_artifact_parameters.dart';

/// {@template pulumi_servicecatalog_product_product_args_doc}
/// The set of arguments for Product.
/// {@endtemplate}
/// {@macro pulumi_servicecatalog_product_product_args_doc}
class const ProductArgs({
  /// Language code. Valid values: `en` (English), `jp` (Japanese), `zh` (Chinese). Default value is `en`.
  final pulumi.Input<String?>? acceptLanguage,

  /// Description of the product.
  final pulumi.Input<String?>? description,

  /// Distributor (i.e., vendor) of the product.
  final pulumi.Input<String?>? distributor,

  /// Name of the product.
  final pulumi.Input<String?>? name,

  /// Owner of the product.
  required final pulumi.Input<String> owner,

  /// Configuration block for provisioning artifact (i.e., version) parameters. See `provisioningArtifactParameters` Block for details.
  required final pulumi.Input<ProductProvisioningArtifactParameters>
  provisioningArtifactParameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Support information about the product.
  final pulumi.Input<String?>? supportDescription,

  /// Contact email for product support.
  final pulumi.Input<String?>? supportEmail,

  /// Contact URL for product support.
  final pulumi.Input<String?>? supportUrl,

  /// Tags to apply to the product. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of product. See [AWS Docs](https://docs.aws.amazon.com/servicecatalog/latest/dg/API_CreateProduct.html#API_CreateProduct_RequestSyntax) for valid list of values.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'description': ?description,
      'distributor': ?distributor,
      'name': ?name,
      'owner': owner,
      'provisioningArtifactParameters':
          pulumi.Input.mapInputValue<
            ProductProvisioningArtifactParameters,
            Map<String, dynamic>
          >(provisioningArtifactParameters, (value) => value.toMap()),
      'region': ?region,
      'supportDescription': ?supportDescription,
      'supportEmail': ?supportEmail,
      'supportUrl': ?supportUrl,
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptionalInput(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      distributor: pulumi.decodeOptionalInput(
        map['distributor'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeInput(map['owner'], pulumi.decodeString),
      provisioningArtifactParameters: pulumi.decodeObjectInput(
        map['provisioningArtifactParameters'],
        ProductProvisioningArtifactParameters.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      supportDescription: pulumi.decodeOptionalInput(
        map['supportDescription'],
        pulumi.decodeString,
      ),
      supportEmail: pulumi.decodeOptionalInput(
        map['supportEmail'],
        pulumi.decodeString,
      ),
      supportUrl: pulumi.decodeOptionalInput(
        map['supportUrl'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
