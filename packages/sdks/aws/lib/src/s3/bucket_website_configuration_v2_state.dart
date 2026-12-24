// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_website_configuration_v2_error_document.dart';
import 'bucket_website_configuration_v2_index_document.dart';
import 'bucket_website_configuration_v2_redirect_all_requests_to.dart';
import 'bucket_website_configuration_v2_routing_rule.dart';

/// Input properties used for looking up and filtering BucketWebsiteConfigurationV2 resources.
class const BucketWebsiteConfigurationV2State({
  /// Name of the bucket.
  final pulumi.Input<String?>? bucket,

  /// Name of the error document for the website. See below.
  final pulumi.Input<BucketWebsiteConfigurationV2ErrorDocument?>? errorDocument,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Name of the index document for the website. See below.
  final pulumi.Input<BucketWebsiteConfigurationV2IndexDocument?>? indexDocument,

  /// Redirect behavior for every request to this bucket's website endpoint. See below. Conflicts with `errorDocument`, `indexDocument`, and `routingRule`.
  final pulumi.Input<BucketWebsiteConfigurationV2RedirectAllRequestsTo?>?
  redirectAllRequestsTo,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// JSON array containing [routing rules](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-s3-websiteconfiguration-routingrules.html) describing redirect behavior and when redirects are applied. Use this parameter when your routing rules contain empty String values (`""`) as seen in the example above.
  final pulumi.Input<String?>? routingRuleDetails,

  /// List of rules that define when a redirect is applied and the redirect behavior. See below.
  final pulumi.Input<List<BucketWebsiteConfigurationV2RoutingRule>?>?
  routingRules,

  /// Domain of the website endpoint. This is used to create Route 53 alias records.
  final pulumi.Input<String?>? websiteDomain,

  /// Website endpoint.
  final pulumi.Input<String?>? websiteEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'errorDocument':
          ?pulumi.Input.mapOptionalInputValue<
            BucketWebsiteConfigurationV2ErrorDocument,
            Map<String, dynamic>
          >(errorDocument, (value) => value.toMap()),
      'expectedBucketOwner': ?expectedBucketOwner,
      'indexDocument':
          ?pulumi.Input.mapOptionalInputValue<
            BucketWebsiteConfigurationV2IndexDocument,
            Map<String, dynamic>
          >(indexDocument, (value) => value.toMap()),
      'redirectAllRequestsTo':
          ?pulumi.Input.mapOptionalInputValue<
            BucketWebsiteConfigurationV2RedirectAllRequestsTo,
            Map<String, dynamic>
          >(redirectAllRequestsTo, (value) => value.toMap()),
      'region': ?region,
      'routingRuleDetails': ?routingRuleDetails,
      'routingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketWebsiteConfigurationV2RoutingRule>,
            List<Map<String, dynamic>>
          >(
            routingRules,
            (value) =>
                pulumi.Input.encodeList<
                  BucketWebsiteConfigurationV2RoutingRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'websiteDomain': ?websiteDomain,
      'websiteEndpoint': ?websiteEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      errorDocument: pulumi.decodeOptionalObjectInput(
        map['errorDocument'],
        BucketWebsiteConfigurationV2ErrorDocument.fromMap,
      ),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      indexDocument: pulumi.decodeOptionalObjectInput(
        map['indexDocument'],
        BucketWebsiteConfigurationV2IndexDocument.fromMap,
      ),
      redirectAllRequestsTo: pulumi.decodeOptionalObjectInput(
        map['redirectAllRequestsTo'],
        BucketWebsiteConfigurationV2RedirectAllRequestsTo.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routingRuleDetails: pulumi.decodeOptionalInput(
        map['routingRuleDetails'],
        pulumi.decodeString,
      ),
      routingRules: pulumi.decodeOptionalInput(
        map['routingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketWebsiteConfigurationV2RoutingRule.fromMap,
        ),
      ),
      websiteDomain: pulumi.decodeOptionalInput(
        map['websiteDomain'],
        pulumi.decodeString,
      ),
      websiteEndpoint: pulumi.decodeOptionalInput(
        map['websiteEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
