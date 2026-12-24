// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventDestinationCloudwatchDestination({
  /// Default value for the event
  required final pulumi.Input<String> defaultValue,

  /// Name for the dimension
  required final pulumi.Input<String> dimensionName,

  /// Source for the value. May be any of `"messageTag"`, `"emailHeader"` or `"linkTag"`.
  required final pulumi.Input<String> valueSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': defaultValue,
      'dimensionName': dimensionName,
      'valueSource': valueSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      dimensionName: pulumi.decodeInput(
        map['dimensionName'],
        pulumi.decodeString,
      ),
      valueSource: pulumi.decodeInput(map['valueSource'], pulumi.decodeString),
    );
  }
}
