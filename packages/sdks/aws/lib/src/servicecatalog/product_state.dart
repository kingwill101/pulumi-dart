// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'product_provisioning_artifact_parameters.dart';

/// Input properties used for looking up and filtering Product resources.
class const ProductState({
  /// Language code. Valid values: `en` (English), `jp` (Japanese), `zh` (Chinese). Default value is `en`.
  final pulumi.Input<String?>? acceptLanguage,

  /// ARN of the product.
  final pulumi.Input<String?>? arn,

  /// Time when the product was created.
  final pulumi.Input<String?>? createdTime,

  /// Description of the product.
  final pulumi.Input<String?>? description,

  /// Distributor (i.e., vendor) of the product.
  final pulumi.Input<String?>? distributor,

  /// Whether the product has a default path. If the product does not have a default path, call `ListLaunchPaths` to disambiguate between paths.  Otherwise, `ListLaunchPaths` is not required, and the output of ProductViewSummary can be used directly with `DescribeProvisioningParameters`.
  final pulumi.Input<bool?>? hasDefaultPath,

  /// Name of the product.
  final pulumi.Input<String?>? name,

  /// Owner of the product.
  final pulumi.Input<String?>? owner,

  /// Configuration block for provisioning artifact (i.e., version) parameters. See `provisioningArtifactParameters` Block for details.
  final pulumi.Input<ProductProvisioningArtifactParameters?>?
  provisioningArtifactParameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the product.
  final pulumi.Input<String?>? status,

  /// Support information about the product.
  final pulumi.Input<String?>? supportDescription,

  /// Contact email for product support.
  final pulumi.Input<String?>? supportEmail,

  /// Contact URL for product support.
  final pulumi.Input<String?>? supportUrl,

  /// Tags to apply to the product. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of product. See [AWS Docs](https://docs.aws.amazon.com/servicecatalog/latest/dg/API_CreateProduct.html#API_CreateProduct_RequestSyntax) for valid list of values.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'arn': ?arn,
      'createdTime': ?createdTime,
      'description': ?description,
      'distributor': ?distributor,
      'hasDefaultPath': ?hasDefaultPath,
      'name': ?name,
      'owner': ?owner,
      'provisioningArtifactParameters':
          ?pulumi.Input.mapOptionalInputValue<
            ProductProvisioningArtifactParameters,
            Map<String, dynamic>
          >(provisioningArtifactParameters, (value) => value.toMap()),
      'region': ?region,
      'status': ?status,
      'supportDescription': ?supportDescription,
      'supportEmail': ?supportEmail,
      'supportUrl': ?supportUrl,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptionalInput(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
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
      hasDefaultPath: pulumi.decodeOptionalInput(
        map['hasDefaultPath'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      provisioningArtifactParameters: pulumi.decodeOptionalObjectInput(
        map['provisioningArtifactParameters'],
        ProductProvisioningArtifactParameters.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
