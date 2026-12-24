// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigOtherCloudStartingLocationAwsLocation({
  /// The AWS account ID that this discovery config applies to. Within an organization, you can find the AWS account ID inside an AWS account ARN. Example: arn:&lt;partition&gt;:organizations::&lt;management-account-id&gt;:account/&lt;organization-id&gt;/&lt;account-id&gt;
  final pulumi.Input<String?>? accountId,

  /// All AWS assets stored in Asset Inventory that didn't match other AWS discovery configs.
  final pulumi.Input<bool?>? allAssetInventoryAssets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allAssetInventoryAssets': ?allAssetInventoryAssets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      allAssetInventoryAssets: pulumi.decodeOptionalInput(
        map['allAssetInventoryAssets'],
        pulumi.decodeBool,
      ),
    );
  }
}
