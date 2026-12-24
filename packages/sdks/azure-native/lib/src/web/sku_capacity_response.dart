// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of the App Service plan scale options.
class const SkuCapacityResponse({
  /// Default number of workers for this App Service plan SKU.
  final pulumi.Input<int?>? default_,

  /// Maximum number of Elastic workers for this App Service plan SKU.
  final pulumi.Input<int?>? elasticMaximum,

  /// Maximum number of workers for this App Service plan SKU.
  final pulumi.Input<int?>? maximum,

  /// Minimum number of workers for this App Service plan SKU.
  final pulumi.Input<int?>? minimum,

  /// Available scale configurations for an App Service plan.
  final pulumi.Input<String?>? scaleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'elasticMaximum': ?elasticMaximum,
      'maximum': ?maximum,
      'minimum': ?minimum,
      'scaleType': ?scaleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeInt),
      elasticMaximum: pulumi.decodeOptionalInput(
        map['elasticMaximum'],
        pulumi.decodeInt,
      ),
      maximum: pulumi.decodeOptionalInput(map['maximum'], pulumi.decodeInt),
      minimum: pulumi.decodeOptionalInput(map['minimum'], pulumi.decodeInt),
      scaleType: pulumi.decodeOptionalInput(
        map['scaleType'],
        pulumi.decodeString,
      ),
    );
  }
}
