// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class TopNFeaturesByAttributionResponse {
  /// Expected value is 'TopNByAttribution'.
  final pulumi.Input<String> filterType;

  /// The number of top features to include.
  final pulumi.Input<int?>? top;

  /// Creates a new [TopNFeaturesByAttributionResponse].
  /// [filterType] Expected value is 'TopNByAttribution'.
  /// [top] The number of top features to include.
  new({required this.filterType, pulumi.Input<int?>? top})
    : top = top ?? pulumi.Input.fromValue(10);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filterType': filterType, 'top': ?top};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterType: pulumi.decodeInput(map['filterType'], pulumi.decodeString),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
    );
  }
}
