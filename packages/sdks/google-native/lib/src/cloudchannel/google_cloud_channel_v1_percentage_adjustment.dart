// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_decimal.dart';

/// An adjustment that applies a flat markup or markdown to an entire bill.
class const GoogleCloudChannelV1PercentageAdjustment({
  /// The percentage of the bill to adjust. For example: Mark down by 1% =&gt; "-1.00" Mark up by 1% =&gt; "1.00" Pass-Through =&gt; "0.00"
  final pulumi.Input<GoogleTypeDecimal?>? percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentage':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleTypeDecimal,
            Map<String, dynamic>
          >(percentage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentage: pulumi.decodeOptionalObjectInput(
        map['percentage'],
        GoogleTypeDecimal.fromMap,
      ),
    );
  }
}
