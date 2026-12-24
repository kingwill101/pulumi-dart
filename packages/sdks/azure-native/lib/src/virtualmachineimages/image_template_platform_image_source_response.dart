// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'platform_image_purchase_plan_response.dart';

/// Describes an image source from [Azure Gallery Images](https://docs.microsoft.com/en-us/rest/api/compute/virtualmachineimages).
class const ImageTemplatePlatformImageSourceResponse({
  /// Image version from the [Azure Gallery Images](https://docs.microsoft.com/en-us/rest/api/compute/virtualmachineimages). This readonly field differs from 'version', only if the value specified in 'version' field is 'latest'.
  required final pulumi.Input<String> exactVersion,

  /// Image offer from the [Azure Gallery Images](https://docs.microsoft.com/en-us/rest/api/compute/virtualmachineimages).
  final pulumi.Input<String?>? offer,

  /// Optional configuration of purchase plan for platform image.
  final pulumi.Input<PlatformImagePurchasePlanResponse?>? planInfo,

  /// Image Publisher in [Azure Gallery Images](https://docs.microsoft.com/en-us/rest/api/compute/virtualmachineimages).
  final pulumi.Input<String?>? publisher,

  /// Image sku from the [Azure Gallery Images](https://docs.microsoft.com/en-us/rest/api/compute/virtualmachineimages).
  final pulumi.Input<String?>? sku,

  /// Specifies the type of source image you want to start with.
  /// Expected value is 'PlatformImage'.
  required final pulumi.Input<String> type,

  /// Image version from the [Azure Gallery Images](https://docs.microsoft.com/en-us/rest/api/compute/virtualmachineimages). If 'latest' is specified here, the version is evaluated when the image build takes place, not when the template is submitted.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exactVersion': exactVersion,
      'offer': ?offer,
      'planInfo':
          ?pulumi.Input.mapOptionalInputValue<
            PlatformImagePurchasePlanResponse,
            Map<String, dynamic>
          >(planInfo, (value) => value.toMap()),
      'publisher': ?publisher,
      'sku': ?sku,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactVersion: pulumi.decodeInput(
        map['exactVersion'],
        pulumi.decodeString,
      ),
      offer: pulumi.decodeOptionalInput(map['offer'], pulumi.decodeString),
      planInfo: pulumi.decodeOptionalObjectInput(
        map['planInfo'],
        PlatformImagePurchasePlanResponse.fromMap,
      ),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
