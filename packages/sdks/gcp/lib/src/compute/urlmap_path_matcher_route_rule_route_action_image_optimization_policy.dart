// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const URLMapPathMatcherRouteRuleRouteActionImageOptimizationPolicy({
  /// Controls whether presets or control parameters specified as URL query
  /// parameters are used to optimize the image. If not specified, the default
  /// value is DISABLED.
  /// Possible values are: `DISABLED`, `ENABLED`.
  final pulumi.Input<String?>? queryParameterInterpretation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryParameterInterpretation': ?queryParameterInterpretation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryParameterInterpretation: pulumi.decodeOptionalInput(
        map['queryParameterInterpretation'],
        pulumi.decodeString,
      ),
    );
  }
}
