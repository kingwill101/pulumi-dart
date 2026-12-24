// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_images_settings_image_criterion_creation_date_condition.dart';
import 'allowed_images_settings_image_criterion_deprecation_time_condition.dart';

class const AllowedImagesSettingsImageCriterion({
  /// Condition based on AMI creation date. See `creationDateCondition` below.
  final pulumi.Input<AllowedImagesSettingsImageCriterionCreationDateCondition?>?
  creationDateCondition,

  /// Condition based on AMI deprecation time. See `deprecationTimeCondition` below.
  final pulumi.Input<
    AllowedImagesSettingsImageCriterionDeprecationTimeCondition?
  >?
  deprecationTimeCondition,

  /// Set of AMI name patterns to allow. Maximum of 50 names.
  final pulumi.Input<List<String>?>? imageNames,

  /// Set of image providers to allow. Maximum of 200 providers. Valid values include `amazon`, `aws-marketplace`, `aws-backup-vault`, `none`, or a 12-digit AWS account ID.
  final pulumi.Input<List<String>?>? imageProviders,

  /// Set of AWS Marketplace product codes to allow. Maximum of 50 product codes.
  final pulumi.Input<List<String>?>? marketplaceProductCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationDateCondition':
          ?pulumi.Input.mapOptionalInputValue<
            AllowedImagesSettingsImageCriterionCreationDateCondition,
            Map<String, dynamic>
          >(creationDateCondition, (value) => value.toMap()),
      'deprecationTimeCondition':
          ?pulumi.Input.mapOptionalInputValue<
            AllowedImagesSettingsImageCriterionDeprecationTimeCondition,
            Map<String, dynamic>
          >(deprecationTimeCondition, (value) => value.toMap()),
      'imageNames': ?imageNames,
      'imageProviders': ?imageProviders,
      'marketplaceProductCodes': ?marketplaceProductCodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationDateCondition: pulumi.decodeOptionalObjectInput(
        map['creationDateCondition'],
        AllowedImagesSettingsImageCriterionCreationDateCondition.fromMap,
      ),
      deprecationTimeCondition: pulumi.decodeOptionalObjectInput(
        map['deprecationTimeCondition'],
        AllowedImagesSettingsImageCriterionDeprecationTimeCondition.fromMap,
      ),
      imageNames: pulumi.decodeOptionalInput(
        map['imageNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      imageProviders: pulumi.decodeOptionalInput(
        map['imageProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      marketplaceProductCodes: pulumi.decodeOptionalInput(
        map['marketplaceProductCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
