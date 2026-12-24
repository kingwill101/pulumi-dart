// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'platform_image_purchase_plan.dart';

/// Describes an image source from [Azure Gallery Images](https://docs.microsoft.com/en-us/rest/api/compute/virtualmachineimages).
class const ImageTemplatePlatformImageSource({
  /// Image offer from the [Azure Gallery Images](https://docs.microsoft.com/en-us/rest/api/compute/virtualmachineimages).
  final pulumi.Input<String?>? offer,

  /// Optional configuration of purchase plan for platform image.
  final pulumi.Input<PlatformImagePurchasePlan?>? planInfo,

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
      'offer': ?offer,
      'planInfo':
          ?pulumi.Input.mapOptionalInputValue<
            PlatformImagePurchasePlan,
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
      offer: pulumi.decodeOptionalInput(map['offer'], pulumi.decodeString),
      planInfo: pulumi.decodeOptionalObjectInput(
        map['planInfo'],
        PlatformImagePurchasePlan.fromMap,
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
