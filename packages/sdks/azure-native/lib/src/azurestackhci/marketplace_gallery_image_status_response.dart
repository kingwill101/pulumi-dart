// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'marketplace_gallery_image_status_download_status_response.dart';
import 'marketplace_gallery_image_status_provisioning_status_response.dart';

/// The observed state of marketplace gallery images
class const MarketplaceGalleryImageStatusResponse({
  /// The download status of the gallery image
  final pulumi.Input<MarketplaceGalleryImageStatusDownloadStatusResponse?>?
  downloadStatus,

  /// MarketplaceGalleryImage provisioning error code
  final pulumi.Input<String?>? errorCode,

  /// Descriptive error message
  final pulumi.Input<String?>? errorMessage,

  /// The progress of the operation in percentage
  final pulumi.Input<double?>? progressPercentage,

  /// Provisioning status of marketplace gallery image
  final pulumi.Input<MarketplaceGalleryImageStatusProvisioningStatusResponse?>?
  provisioningStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'downloadStatus':
          ?pulumi.Input.mapOptionalInputValue<
            MarketplaceGalleryImageStatusDownloadStatusResponse,
            Map<String, dynamic>
          >(downloadStatus, (value) => value.toMap()),
      'errorCode': ?errorCode,
      'errorMessage': ?errorMessage,
      'progressPercentage': ?progressPercentage,
      'provisioningStatus':
          ?pulumi.Input.mapOptionalInputValue<
            MarketplaceGalleryImageStatusProvisioningStatusResponse,
            Map<String, dynamic>
          >(provisioningStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      downloadStatus: pulumi.decodeOptionalObjectInput(
        map['downloadStatus'],
        MarketplaceGalleryImageStatusDownloadStatusResponse.fromMap,
      ),
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      progressPercentage: pulumi.decodeOptionalInput(
        map['progressPercentage'],
        pulumi.decodeNumber,
      ),
      provisioningStatus: pulumi.decodeOptionalObjectInput(
        map['provisioningStatus'],
        MarketplaceGalleryImageStatusProvisioningStatusResponse.fromMap,
      ),
    );
  }
}
